#!/usr/bin/env python3
from pathlib import Path
import argparse,subprocess,json,hashlib,re,datetime,os,sys,time
ROOT=Path(__file__).resolve().parents[1]
FORMATS={'BF16':0,'FP8':1,'NVFP4':2}
SOURCES={'BF16':['bf16_fpmult_to_fp32.sv','author_bf16.sv'],'FP8':['UniCore_SA_GEMM_4b8b.v','UniCore_SA_GEMM_4b8b_bb.v','fp32_add_pipe.sv','author_fp8.sv'],'NVFP4':['UniCore_SA_GEMM_4b8b.v','UniCore_SA_GEMM_4b8b_bb.v','bf16_fpmult_to_fp32.sv','fp32_scale_mult.sv','fp32_add_pipe.sv','author_nvfp4.sv']}
VIVADO=Path(os.environ.get('VIVADO_ROOT','/opt/Xilinx/Downloads/2025.2/Vivado'))
def make(fmt,phase="prepare"):
 p=ROOT/'profiles'/fmt;b=ROOT/'build'/fmt;b.mkdir(parents=True,exist_ok=True)
 manifest={str(x.relative_to(ROOT)):hashlib.sha256(x.read_bytes()).hexdigest()for x in list((p/'rtl').glob('*'))+[ROOT/'rtl/UniCoreMatrix.sv']if x.is_file()}
 (b/(phase+'_manifest.json')).write_text(json.dumps(manifest,indent=2));return p,b

def verify(fmt):
 p,b=make(fmt,'verification');work=b/'simulation';work.mkdir(exist_ok=True)
 if fmt=='BF16':tb=p/'sim/tb_random_matrix.sv';name='tb_random_matrix';old='AuthorBF16Matrix dut(.*);';n=16;lat=192;tag='BF16_RANDOM_MATRIX'
 elif fmt=='FP8':tb=p/'sim/tb_fp8.sv';name='tb_fp8';old='AuthorFP8Matrix dut(.*);';n=32;lat=49;tag='AUTHOR_FP8_MATRIX'
 else:tb=p/'sim/tb_stream.sv';name='tb_stream';old='AuthorNVFP4Matrix dut(.*);';n=32;lat=66;tag='AUTHOR_NVFP4_STREAM'
 s=tb.read_text();assert old in s
 s=s.replace('module '+name,'module tb_unified')
 s=re.sub(r'"../../sim/([^"]+)"',lambda m:'"'+str(p/'sim'/m[1])+'"',s)
 extra='reg token_valid=0;wire[63:0]row_valid;wire[511:0]wd,ad;\n'
 if fmt=='BF16':extra+='assign wd=w_in;assign ad=a_in;\n'
 else:extra+="for(genvar q=0;q<32;q=q+1)begin assign wd[q*16+:16]={8'b0,w_in[q*8+:8]};assign ad[q*16+:16]={8'b0,a_in[q*8+:8]};end\n"
 scales='.w_scale(w_scale),.a_scale(a_scale),.tensor_w(global_w),.tensor_a(global_a)'if fmt=='NVFP4'else ".w_scale(32'b0),.a_scale(32'b0),.tensor_w(32'h3f800000),.tensor_a(32'h3f800000)"
 inst=f'UniCoreMatrix #(.FORMAT({FORMATS[fmt]}))dut(.clk(clk),.rst_n(rst_n),.WqLock(WqLock),.in_valid(token_valid),.w_data(wd),.a_data(ad),{scales},.matrix_out(matrix_out),.row_valid(row_valid));'
 s=s.replace(old,extra+inst)
 # Original benches drive vector k at this negative edge, before subsequent capture edge.
 marker='@(negedge clk);a_in=0;';assert marker in s
 s=s.replace(marker,f'@(negedge clk);token_valid=(k<{n});a_in=0;')
 # Assert row_valid for every output comparison using the original independently checked schedule.
 s=s.replace('checks=checks+1;', 'checks=checks+1;if(!row_valid[row])$fatal(1,"unified row_valid missing");')
 s=s.replace('#0.1;',f'#0.1;for(integer vr=0;vr<64;vr=vr+1)if(row_valid[vr] !== (k>={lat}+vr/4 && k<{lat}+vr/4+{n}))$fatal(1,"unified row_valid unexpected");',1)
 (work/'tb_unified.sv').write_text(s)
 commands=[['xvhdl',*[str(x)for x in(p/'rtl').glob('*.vhdl')]],['xvlog','--sv',*[str(p/'rtl'/x)for x in SOURCES[fmt]],str(ROOT/'rtl/UniCoreMatrix.sv'),str(work/'tb_unified.sv')],['xelab','tb_unified','-s','unified_sim'],['xsim','unified_sim','-runall']]
 env=os.environ.copy();env['PATH']=str(VIVADO/'bin')+os.pathsep+env.get('PATH','')
 log=b/'verification.log'
 with log.open('w')as f:
  for cmd in commands:
   f.write('COMMAND '+' '.join(cmd)+'\n');f.flush();ret=subprocess.run(cmd,cwd=work,env=env,stdout=f,stderr=subprocess.STDOUT)
   if ret.returncode:raise RuntimeError(f'{fmt} command failed; see {log}')
 s=log.read_text();ok='Fatal:'not in s and 'ERROR:'not in s and re.search(tag+r' checks=\d+ errors=0\b',s)
 (b/'verification.json').write_text(json.dumps({'format':fmt,'passed':bool(ok),'log':str(log),'model':'independent profile numerical reference','top':'UniCoreMatrix'},indent=2))
 if not ok:raise RuntimeError(f'{fmt} validation failed: {log}')
 print('PASS',fmt,'UniCoreMatrix matrix values and row_valid',flush=True)

def synth(fmt):
 p,b=make(fmt,'synthesis')
 xdc=b/'matrix.xdc'
 xdc.write_text('create_clock -name core_clk -period 3.333 [get_ports clk]\nset_input_delay 0.2 -clock core_clk [get_ports {WqLock in_valid w_data[*] a_data[*] w_scale[*] a_scale[*] tensor_w[*] tensor_a[*]}]\nset_output_delay 0.2 -clock core_clk [get_ports {matrix_out[*] row_valid[*]}]\nset_false_path -from [get_ports rst_n]\n')
 tcl=b/'synthesis.tcl'
 lines=['set_param general.maxThreads 8','create_project -in_memory -part xcvu9p-fsgd2104-2L-e']
 lines += ['read_vhdl {'+str(x)+'}' for x in sorted((p/'rtl').glob('*.vhdl'))]
 lines += ['read_verilog -sv {'+str(p/'rtl'/x)+'}' for x in SOURCES[fmt]]
 lines += ['read_verilog -sv {'+str(ROOT/'rtl/UniCoreMatrix.sv')+'}','read_xdc {'+str(xdc)+'}']
 lines += [f'synth_design -mode out_of_context -shreg_min_size 1000 -top UniCoreMatrix -generic FORMAT={FORMATS[fmt]} -part xcvu9p-fsgd2104-2L-e -flatten_hierarchy none']
 reports = [
  ('report_utilization -hierarchical -hierarchical_min_primitive_count 0 -file','synth_util.rpt'),
  ('report_utilization -file','synth_capacity.rpt'),
  ('report_timing_summary -delay_type min_max -report_unconstrained -file','synth_timing.rpt'),
  ('report_timing -max_paths 10 -file','synth_critical.rpt'),
 ]
 lines.extend(command+' {'+str(b/name)+'}' for command,name in reports)
 lines.append('write_checkpoint -force {'+str(b/'synth.dcp')+'}')
 tcl.write_text('\n'.join(lines)+'\n')
 log=b/'synthesis.log'
 with log.open('w') as out:
  subprocess.run([str(VIVADO/'bin/vivado'),'-mode','batch','-nojournal','-source',str(tcl)],cwd=b,stdout=out,stderr=subprocess.STDOUT,check=True)
 print('DONE',fmt,'synthesis',flush=True)

if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('action',choices=['verify','synth','prepare']);ap.add_argument('--format',choices=[*FORMATS,'ALL'],default='ALL');a=ap.parse_args()
 try:
  for fmt in(FORMATS if a.format=='ALL'else[a.format]):
   if a.action=='verify':verify(fmt)
   elif a.action=='synth':synth(fmt)
   else:make(fmt);print('PREPARED',fmt)
 except Exception as e:print(str(e),file=sys.stderr);sys.exit(1)
