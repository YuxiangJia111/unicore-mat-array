from pathlib import Path
import json,argparse
r=Path(__file__).resolve().parents[1];ap=argparse.ArgumentParser();ap.add_argument('--stage',choices=['synth','route'],default='route');a=ap.parse_args();out=[]
for fmt in ['BF16','FP8','NVFP4']:
 b=r/'build'/fmt;p=b/(a.stage+'_util.rpt');v={'format':fmt,'stage':a.stage,'available':p.exists()}
 if p.exists():
  cats={'core_float_accum':[],'core_integer_accum':[],'output_float_merge':[]}
  for line in p.read_text().splitlines():
   c=[x.strip()for x in line.split('|')]
   if len(c)<=11:continue
   name,mod=c[1:3]
   try:res={'LUT':int(c[3]),'FF':int(c[7]),'DSP':int(c[11])}
   except ValueError:continue
   if name=='UniCoreMatrix':v['total']=res
   if mod.startswith('fp32_add_pipe'):
    cats['core_float_accum'if name.startswith('accum')else'output_float_merge'].append(res)
   if mod.startswith('Dual_Accumulator'):cats['core_integer_accum'].append(res)
  v['breakdown']={}
  for cat,items in cats.items():
   if not items:continue
   total={k:sum(x[k]for x in items)for k in ['LUT','FF','DSP']}
   div=64 if cat=='output_float_merge'else(256 if fmt=='NVFP4' else 128)
   v['breakdown'][cat]={'instances':len(items),'total':total,'chains_or_trees':div,'mean_per_chain_or_tree':{k:x/div for k,x in total.items()}}
 out.append(v)
(r/'reports'/('resources_'+a.stage+'.json')).write_text(json.dumps(out,indent=2))
print(json.dumps(out,indent=2))
