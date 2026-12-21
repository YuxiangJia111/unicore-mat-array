from pathlib import Path
import random,struct
r=Path(__file__).resolve().parents[1];rng=random.Random(20261119)
def f(x):return struct.unpack('>f',struct.pack('>I',x))[0]
def bits(x):return struct.unpack('>I',struct.pack('>f',x))[0]
def rn(x):return f(bits(x))
def e4(x):return(x&7)*2**-9 if x>>3==0 else(1+(x&7)/8)*2**((x>>3)-7)
def fp4(x):return(-1 if x&8 else 1)*[0,.5,1,1.5,2,3,4,6][x&7]
def pack(v):return sum(v[b][k]<<(((b//2)*16+k)*8+(b%2)*4)for b in range(4)for k in range(16))
def expected(w,ws,a,asc):
 p=[]
 for b in range(4):
  dot=sum(fp4(x)*fp4(y)for x,y in zip(w[b],a[b]));bs=rn(e4(ws[b])*e4(asc[b]));p.append(rn(rn(dot*bs)*rn(1.125*.875)))
 return bits(rn(rn(p[0]+p[1])+rn(p[2]+p[3])))
W=[];WS=[];A=[];AS=[];out=[]
for frame in range(2):
 w=[[[rng.randrange(16)for _ in range(16)]for _ in range(4)]for _ in range(64)];ws=[[rng.randrange(1,127)for _ in range(4)]for _ in range(64)]
 a=[[rng.randrange(16)for _ in range(16)]for _ in range(4)];asc=[rng.randrange(1,127)for _ in range(4)]
 W+=w;WS+=ws;A.append(a);AS.append(asc);out.extend(expected(w[row],ws[row],a,asc)for row in range(64))
files={'w':[f'{pack(x):064x}'for x in W],'ws':[f'{sum(v<<(8*j)for j,v in enumerate(x)):08x}'for x in WS],'a':[f'{pack(x):064x}'for x in A],'as':[f'{sum(v<<(8*j)for j,v in enumerate(x)):08x}'for x in AS],'expected':[f'{v:08x}'for v in out]}
A=[];AS=[];out=[]
for n in range(32):
 a=[[rng.randrange(16)for _ in range(16)]for _ in range(4)];asc=[rng.randrange(1,127)for _ in range(4)];A.append(a);AS.append(asc);out.extend(expected(W[row],WS[row],a,asc)for row in range(64))
files.update({'stream_a':[f'{pack(x):064x}'for x in A],'stream_as':[f'{sum(v<<(8*j)for j,v in enumerate(x)):08x}'for x in AS],'stream_expected':[f'{v:08x}'for v in out]})
for name,lines in files.items():(r/'sim'/(name+'.hex')).write_text('\n'.join(lines)+'\n')
print('generated all-E2M1-code random matrices')
