"""Plot both initializations of the branch solver. All data are local."""
import os
for key in ['OPENBLAS_NUM_THREADS','MKL_NUM_THREADS','OMP_NUM_THREADS']:
    os.environ[key]='1'
from pathlib import Path
import numpy as np,json
from scipy.interpolate import make_interp_spline
from scipy.special import ndtr
def gaussian(x):return np.exp(-.5*x*x)/np.sqrt(2*np.pi)
base=Path(__file__).resolve().parent
from evaluate_table import Policy
class Law:
 def __init__(self,centered,j):
  p=Policy(j/10,alternative=(centered!=(j<=3)))
  self.c=np.array(p.knots)
  self.a,self.b=np.array(p.pieces).T
  self.jump=self.c[abs(np.diff(self.a)+self.c*np.diff(self.b))>1]
  self.pieces=2*len(self.a)-int(self.a[0]==0)
 def __call__(self,x):
  i=np.searchsorted(self.c,abs(x),'right')
  return np.sign(x)*(self.a[i]+self.b[i]*abs(x))
def load(f):return f,f.c
def grid(cuts,n=16):
 cuts=np.unique(np.r_[cuts, np.arange(0,61)])
 a,b=cuts[:-1],cuts[1:]
 q,w=np.polynomial.legendre.leggauss(n)
 # preserve narrow panels
 mid=a+(b-a)/2
 r=(b-a)/2
 x=mid[:,None]+r[:,None]*q
 return x.ravel(),(w*r[:,None]*(2/5)*gaussian(x/5)).ravel()
def htab(name,dy,n):
 signal,cuts,*_=load(name)
 x,p=grid(cuts,n)
 u=signal(x)
 y=np.arange(0,64+dy/2,dy)
 out,den=np.empty_like(y),np.empty_like(y)
 for i in range(0,len(y),256):
  t=y[i:i+256,None]
  left=gaussian(t-u)*p
  right=gaussian(t+u)*p
  den[i:i+len(t)]=(left+right).sum(axis=1)
  out[i:i+len(t)]=((left-right)@u)/den[i:i+len(t)]
 spl=make_interp_spline(np.r_[-y[:0:-1],y],np.r_[-out[:0:-1],out],k=5)
 den[0]*=.5
 assert abs(den.sum()*dy-1)<1.e-12
 return spl,den*dy,y,out
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
from matplotlib.lines import Line2D
out=Path(__file__).resolve().parents[1]/'figures'
out.mkdir(exist_ok=True)
plt.rcParams.update({'font.size':10,'font.family':'DejaVu Sans','pdf.fonttype':42,
    'axes.edgecolor':'#b9c5cb','axes.labelcolor':'#102f44','xtick.color':'#365263','ytick.color':'#365263','mathtext.fontset':'dejavusans'})
fig,axs=plt.subplots(2,3,figsize=(9.7,5.12),sharex=True,sharey=True)
fig.subplots_adjust(left=.084,right=.989,bottom=.13,top=.816,hspace=.245,wspace=.11)
styles=[dict(c='#097275',lw=2.65,alpha=.9),dict(c='#b24a1a',lw=1.55,ls=(0,(3.1,2.3)))]
for j,col in zip([2,4,5],axs.T):
 a,b=col
 a.set_title(r'$k='+str(j/10)+'$',pad=6,color='#153951',fontsize=12)
 for ax in col:
  ax.axhline(0,c='#b8c4c9',lw=.8);ax.axvline(0,c='#b8c4c9',lw=.8)
  ax.grid(alpha=.18,lw=.7)
  ax.set(xlim=(-10,10),ylim=(-12,12),xticks=[-10,-5,0,5,10],yticks=[-10,-5,0,5,10])
  ax.tick_params(length=2.8,pad=3.,labelsize=9)
 for sty,name in zip(styles,[True,False]):
  f=Law(name,j)
  c=f.jump[f.jump<10]
  cuts=np.r_[-10,-c[::-1],([0] if f.a[0]!=0 else []),c,10]
  for l,r in zip(cuts[:-1],cuts[1:]):
   x=np.linspace(l+1e-10,r-1e-10,180)
   a.plot(x,f(x),**sty)
  x=np.linspace(-10,10,801)
  H=htab(f,.025,6)[0]
  b.plot(x,H(x),**sty)
axs[0,0].set_ylabel(r'Signal $s(x)$')
axs[1,0].set_ylabel(r'Receiver $h_s(y)$')
for a in axs[0]: a.tick_params(labelbottom=False)
fig.text(.54,.026,'State $x$ (top) or observation $y$ (bottom)',ha='center',color='#203f50')
fig.legend([Line2D([0,1],[0,0],**sty) for sty in styles],['Branch through zero','Jump at zero'],ncol=2,loc='upper center',bbox_to_anchor=(.53,1.008),frameon=False,handlelength=3.4)
fig.savefig(out/'policies.pdf',dpi=180,metadata={'CreationDate':None,'ModDate':None})
