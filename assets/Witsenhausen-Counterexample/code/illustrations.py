"""Recreate the schematic diagrams in Sections 3 and 6 with NumPy and Matplotlib."""
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
out = Path(__file__).resolve().parents[1] / 'figures'
out.mkdir(exist_ok=True)
blue,orange,teal='#1A3852','#B74714','#00776F'
ink,axis,grid='#142F43','#657884','#D9E1E5'
pale,light='#D8EDEB','#FBE7D9'
plt.rcParams.update({'font.size':9,'font.family':'DejaVu Sans','mathtext.fontset':'stix',
    'text.color':ink,'axes.labelcolor':ink,'axes.edgecolor':axis,'axes.linewidth':.65,
    'xtick.color':ink,'ytick.color':ink,'xtick.labelsize':8,'ytick.labelsize':8,
    'xtick.major.width':.55,'ytick.major.width':.55,'xtick.major.size':2.6,'ytick.major.size':2.6,
    'pdf.fonttype':42,'axes.spines.top':False,'axes.spines.right':False,
    'axes.labelpad':1.5,'path.simplify':False,'axes.unicode_minus':True,
    'lines.solid_capstyle':'round','lines.solid_joinstyle':'round'})
def panels(titles,height=1.97,**opts):
    fig,axs=plt.subplots(1,2,figsize=(6.46,height))
    settings=dict(left=.075,right=.988,top=.825,bottom=.24,wspace=.29)
    fig.subplots_adjust(**(settings|opts))
    for a,title in zip(axs,titles):
        a.set_title(title,loc='left',size=9.4,pad=6)
        a.set_axisbelow(True)
    return fig,axs
def save(fig,name):
    fig.savefig(out/(name+'.pdf'),metadata={'CreationDate':None,'Author':'Kaiqing Zhang'})
    plt.close(fig)
# Four representative prefixes, in lexicographic order. Scores are illustrative.
fig,(a,b)=panels(['(a)  Bounds for each prefix','(b)  Selecting a retained prefix'],height=2.12,left=.060,right=.982,bottom=.255,wspace=.24)
a.set(xlim=(-.8,4.8),ylim=(.45,4.56),yticks=[4,3,2,1],yticklabels=[rf'$\pi_{chr(64+i)}$' for i in range(1,5)],xticks=[0,1,2,3,4],xlabel=r'Score relative to $z_q$, in units of $\eta_q$')
a.tick_params(axis='y',labelsize=10)
a.axvspan(-.5,.5,color=pale,lw=0)
a.axvline(3,color=orange,ls=(0,(4,3)),lw=.95)
for y,x,c in [(4,0,blue),(3,.26,teal),(2,2.25,blue),(1,3.85,orange)]:
    a.plot([x-.5,x+.5],[y,y],color=c,lw=1.5,marker='|',ms=5)
    a.plot(x,y,'o',color=c,ms=4)
a.text(3.18,4,'Cutoff',color=orange,va='center',fontsize=8.4)
b.set(xlim=(-.55,3.55),ylim=(0,1))
b.axis('off')
b.axvspan(-.45,.5,ymin=.41,ymax=.60,fc=light,ec='none')
b.axvspan(.5,2.45,ymin=.41,ymax=.60,fc=pale,ec='none')
b.annotate('',xy=(3.52,.505),xytext=(-.5,.505),arrowprops=dict(arrowstyle='->',lw=.8,color=axis))
b.plot([.5,.5],[.31,.75],lw=.95,ls=(0,(3,2)),color=axis)
b.text(.5,.8,r'$r_{q-1}$',ha='center',fontsize=11)
for i,(desc,c) in enumerate(zip(['Earlier','Selected','Later','Rejected'],[blue,teal,blue,orange])):
    b.plot(i,.505,marker='x' if i==3 else 'o',ms=5 if i==1 else 4,color=c)
    b.text(i,.645,rf'$\bar\pi_{chr(65+i)}$',ha='center',color=c,fontsize=11)
    b.text(i,.24,desc,ha='center',color=c,fontsize=8.1)
b.text(1.5,-.235,'Lexicographic order',ha='center')
save(fig,'prefixes')

# Each signal has two increasing branches. The comparison uses identical states.
fig,(a,b)=panels(['(a)  Two nearby switches','(b)  Squared error in the first action'],height=2.03,left=.048,right=.983,bottom=.265,wspace=.21)
l,r=.42,.58
for ax in (a,b):
    ax.set(xlim=(0,1),xticks=[l,r],xticklabels=[r'$a_i$',r'$r_i$'],yticks=[],xlabel=r'Initial state $x$')
    ax.tick_params(axis='x',labelsize=10)
    ax.axvspan(l,r,color=light,lw=0)
    for x in [l,r]: ax.axvline(x,lw=.58,ls=(0,(2,3)),color=axis)
a.set_ylim(-.07,1.23)
b.set_ylim(0,1.03)
def curve(x,high,ref):
    return .25*x + .12*x*x + .68*high + .13*ref
for ref,c,sw in [(0,blue,r),(1,teal,l)]:
    for side,(u,v) in enumerate([(0,sw),(sw,1)]):
        x=np.linspace(u,v,100)
        a.plot(x,curve(x,side,ref),lw=1.65,color=c)
        a.plot(sw,curve(sw,side,ref),'o',ms=3.65,mec=c,mfc=c if side else 'white')
a.text(.14,.31,r'$\iota(x)$',color=teal,fontsize=11)
a.text(.70,.685,r'$t(x)$',color=blue,fontsize=11)
for u,v in [(0,l),(l,r),(r,1)]:
    x=np.linspace(u,v,100)
    z=(curve(x,u>=l,1)-curve(x,u>=r,0))**2
    b.fill_between(x,z,color=orange if u==l else teal,alpha=.20,lw=0)
    b.plot(x,z,lw=1.65,color=orange if u==l else teal)
b.text(.5,.81,r'$(\iota(x)-t(x))^2$',ha='center',fontsize=10.5)
b.text(.5,.34,r'$B_i$',color=orange,ha='center',fontsize=11)
save(fig,'switches')
