"""Generate the three panels of the policy figure directly from signal400.json."""
from pathlib import Path
import sys
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.collections import LineCollection
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
from policy400 import CUTS, LEVELS, u2
navy="#183d5c"
teal="#00796e"
rust="#b74c1a"
ink="#1a344b"
plt.rcParams.update({'font.size':9,'font.family':'DejaVu Sans','mathtext.fontset':'stix',
    'text.color':ink,'axes.labelcolor':ink,'axes.edgecolor':'#6d7d88','axes.linewidth':0.6,
    'xtick.color':ink,'ytick.color':ink,'xtick.labelsize':8,'ytick.labelsize':8,
    'xtick.major.width':.55,'ytick.major.width':.55,'xtick.major.size':2.7,'ytick.major.size':2.7,
    'pdf.fonttype':42,'path.simplify':False,'axes.unicode_minus':True})
fig,axs=plt.subplots(1,3,figsize=(6.46,2.08))
fig.subplots_adjust(left=.061,right=.982,top=.825,bottom=.231,wspace=.36)
p=15
v=np.array(LEVELS)
t=np.clip(np.r_[-np.inf,CUTS,np.inf],-p,p)
c=np.column_stack([t[:-1],t[1:]])
use=(c[:,1]>c[:,0])
for i, (ax,title,lab) in enumerate(zip(axs,["(a)   Signal","(b)   First action","(c)   Second action"],
        [r'$s_{400}(x)$',r'$u_1(x)=s_{400}(x)-x$',r'$u_2(y)=h_{s_{400}}(y)$'])):
    ax.spines[['right','top']].set_visible(False)
    ax.set_axisbelow(True)
    ax.grid(axis='y',color='#dce5e8',lw=.55)
    ax.set_xlim([-p,p]);ax.set_xticks([-15,-10,0,10,15])
    ax.set_ylim((-4,4) if i==1 else (-15.4,15.4))
    ax.set_yticks([-3,0,3] if i==1 else [-12,-6,0,6,12])
    ax.tick_params(pad=2)
    ax.set_xlabel("Initial state "+r'$x$' if i<2 else "Observation "+r'$y$',labelpad=2.)
    ax.set_title(title+' '+[r'$s_{400}(x)$',r'$u_1(x)$',r'$u_2(y)$'][i],loc='left',fontsize=8.4,pad=8)
    if i<2:
        y=v[:,None]-i*c
        groups=np.array_split(np.flatnonzero(use),np.where(np.diff(v[use])>1)[0]+1)
        for group in groups:
            ax.plot(c[group].ravel(),y[group].ravel(),color=[navy,rust][i],lw=1.65 if i==0 else 1.3,solid_capstyle="butt")
    else:
        yy=np.linspace(-p,p,1501)
        h=np.array([u2(t) for t in yy])
        assert np.max(np.abs(h+h[::-1]))<1e-10
        ax.plot(yy,h,lw=1.65,color=teal)
fig.savefig(here/'actions.pdf',metadata={'Title':'Finite signal and control laws','CreationDate':None})
