from pathlib import Path
import json,random,struct,math
r=Path(__file__).resolve().parents[1];tables=json.loads((r/'sim/compensation.json').read_text());rng=random.Random(20261119)
def f32(x):return struct.unpack('>f',struct.pack('>f',float(x)))[0]
def bits(x):return struct.unpack('>I',struct.pack('>f',float(x)))[0]
def prod_raw(a,b):
 if a&127==0 or b&127==0:return 0
 ds=tables['ds'][a&7][b&7];us=tables['us'][a&7][b&7];s=(a&127)+(b&127)-56+ds
 if s<0:return 0
 code=(s&255)*2+us;e=code>>4;m=code&15;v=(16+m)<<e
 return -v if (a^b)&128 else v
valid=[x for x in range(256)if x&127!=127]
def gen():return rng.choice(valid)
W=[[[gen()for _ in range(16)]for _ in range(64)]for _ in range(2)]
A=[[[gen()for _ in range(16)]for _ in range(32)]for _ in range(2)]
# Explicit signed zeros against large finite operands, to exercise zero masking.
for g in range(2):
 for row in range(0,64,8):W[g][row][row%16]=128
 for n in range(0,32,4):A[g][n][n%16]=0
for name,data in [('w',[row for gp in W for row in gp]),('a',[row for gp in A for row in gp])]:
 (r/f'sim/{name}.hex').write_text('\n'.join(f'{sum(x<<(8*k)for k,x in enumerate(row)):032x}'for row in data)+'\n')
outs=[]
for n in range(32):
 for row in range(64):
  p=[f32(sum(prod_raw(W[g][row][k],A[g][n][k])for k in range(16))/2048)for g in range(2)]
  outs.append(f'{bits(f32(p[0]+p[1])):08x}')
(r/'sim/expected.hex').write_text('\n'.join(outs)+'\n')
print('FP8 reference: original compensated approximate products, signed36-bit accumulation, FP32 output')
