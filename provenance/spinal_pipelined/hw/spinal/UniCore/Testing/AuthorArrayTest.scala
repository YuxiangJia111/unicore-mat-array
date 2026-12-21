package UniCore.Testing
import spinal.core._
import spinal.core.sim._
import UniCore.Config
import UniCore.SA._
object AuthorArrayTest extends App {
val full=args.contains("full")
val gr=if(full)2 else 1;val tr=if(full)16 else 2;val tc=if(full)8 else 2
val dr=if(full)4 else 2;val dc=2
Config.sim.compile(UniCore_SA_GEMM_4b8b(gr,tr,tc,dr,dc,18)).doSim{dut=>
dut.clockDomain.forkStimulus(10)
dut.io.WqLock #= false;dut.io.PE_Mode #= false;dut.io.FP6FP8FmtSel_A #= true;dut.io.FP6FP8FmtSel_W #= true
for(g<-0 until gr;c<-0 until tc;d<-0 until dc){
dut.io.DinTop_W_4b_L(g)(c)(d)#=0;dut.io.DinTop_W_4b_R(g)(c)(d)#=0
dut.io.DinTop_A_4b_L(g)(c)(d)#=0;dut.io.DinTop_A_4b_R(g)(c)(d)#=0
dut.io.DynFP3FP4FmtSel_L(g)(c)(d)#=6;dut.io.DynFP3FP4FmtSel_R(g)(c)(d)#=6
dut.io.Z_E3M2_L(g)(c)(d)#=0;dut.io.Z_E3M2_R(g)(c)(d)#=0
}
dut.clockDomain.waitSampling(5)
for(mode<-Seq(false,true);reload<-0 until 2){
dut.io.PE_Mode #= mode;dut.io.WqLock#=false
val w=if(reload==0)1 else -1
// E2M1:1=0x2,2=0x4; E4M3:1=0x38,2=0x40.
val wb=if(mode){if(w==1)0x38 else 0xb8}else{if(w==1)2 else 10}
val ab=if(mode)0x38 else 2
for(g<-0 until gr;c<-0 until tc;d<-0 until dc){
dut.io.DinTop_W_4b_L(g)(c)(d)#=(if(mode)(wb>>4) else wb)
dut.io.DinTop_W_4b_R(g)(c)(d)#=(if(mode)(wb&15) else wb)
dut.io.DinTop_A_4b_L(g)(c)(d)#=(if(mode)(ab>>4) else ab)
dut.io.DinTop_A_4b_R(g)(c)(d)#=(if(mode)(ab&15) else ab)
}
dut.clockDomain.waitSampling(tr*dr+10)
dut.io.WqLock#=true
// Change incoming weights while locked; stored matrix must stay unchanged.
for(g<-0 until gr;c<-0 until tc;d<-0 until dc){dut.io.DinTop_W_4b_L(g)(c)(d)#=0;dut.io.DinTop_W_4b_R(g)(c)(d)#=0}
dut.clockDomain.waitSampling(tr*(dr+1)+tc+20)
for(g<-0 until gr;t<-0 until tr;r<-0 until dr){
def signed18(x:BigInt):BigInt=if(x.testBit(17))x-(BigInt(1)<<18)else x
val l=signed18(dut.io.PSumOut_L(g)(t)(r).toBigInt);val rr=signed18(dut.io.PSumOut_R(g)(t)(r).toBigInt)
val expected=BigInt(w*tc*dc)
if(mode){val combined=(l<<18)+(rr & ((BigInt(1)<<18)-1));assert(combined==expected*2048,s"FP8 g=$g t=$t r=$r got=$combined expected=${expected*2048}")}
else{assert(l==expected*16,s"FP4 L=$l expected=${expected*16}");assert(rr==expected*16,s"FP4 R=$rr expected=${expected*16}")}
}
println(s"ARRAY PASS full=$full fp8=$mode weight=$w")
}
}
}
