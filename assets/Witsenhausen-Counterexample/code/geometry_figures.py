"""Generate the four diagrams, the allocation plot, and the prediction table.

Use Python with NumPy >= 2, SciPy and Matplotlib. Sources are read relative to
this script. Only the cost intervals in fit_costs/bounds.csv use outward bounds.
The rendered curves, ordinates and leading-term predictions are illustrations.
"""
from pathlib import Path
import csv
import json
import os
os.environ['OPENBLAS_NUM_THREADS']='1'
import numpy as np
from numpy.polynomial.chebyshev import chebder,chebval
from scipy.special import ndtr
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D

root=Path(__file__).resolve().parents[1]
out=root/'figures'
out.mkdir(exist_ok=True)
base=root/'code'/'fit_costs'
budgets=(90,180,360,720)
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
def phi(x):return np.exp(-.5*x*x)/np.sqrt(2*np.pi)
def fitted(j):
    name=f'k0.{j}0_s5_'+('centered' if j<=3 else 'shifted')+'.fit.json'
    return json.loads((base/'inputs'/'fits'/name).read_text())
def branch(p,i,x,d=0):
    a,b=p['cuts'][i:i+2]
    return chebval((2*x-a-b)/(b-a),chebder(p['coef'][i],m=d))*(2/(b-a))**d
def supporting():
    # Integrate over the source by branch, then over the noisy observation.
    p=fitted(2)
    c=p['cuts'][1]
    a,b=branch(p,0,c),branch(p,1,c)
    z,w=np.polynomial.legendre.leggauss(64)
    u=[]; mass=[]
    for i,(left,right) in enumerate(zip(p['cuts'],p['cuts'][1:])):
        x=left+(z+1)*(right-left)/2
        u.extend(branch(p,i,x)); mass.extend(phi(x/5)*w*(right-left)/10)
    u.append(p['tail']); mass.append(ndtr(-p['cuts'][-1]/5))
    u=np.r_[u,-np.asarray(u)]; mass=np.r_[mass,mass]
    assert abs(np.sum(mass)-1)<1.e-12
    y=np.linspace(-14,22,2881)
    W=phi(y[:,None]-u)*mass
    h=(W@u)/W.sum(axis=1)
    def H(v):
        return .04*v*v+np.trapezoid((v[:,None]-h)**2*phi(y-v[:,None]),y,axis=1)
    v=np.sort(np.r_[np.linspace(-1.05,7.65,450),a,b])
    obj=H(v); val=H(np.array([a,b]))
    line=val[0]+.08*c*(v-a)
    assert abs(val[1]-val[0]-.08*c*(b-a))<1.e-10
    assert (obj-line).min()>-1.e-10
    print('First positive cut, traces, chord slope:',c,a,b,.08*c)
    fig,(l,r)=panels(['(a)  Equal conditional costs at a switch','(b)  The corresponding switch'],2.03,
                     left=.052,wspace=.265,bottom=.22)
    l.fill_between(v,line,obj,where=(v>=a)&(v<=b),color=pale)
    l.plot(v,obj,c=blue,lw=1.65)
    l.plot(v,line,c=orange,lw=1.35,ls=(0,(4,2)))
    l.scatter([a,b],val,s=17,c=orange,zorder=5)
    l.set(xlim=(-1.05,7.65),ylim=(-.85,max(obj)*1.13),xlabel=r'Signal value $v$')
    l.set_xticks([a,b],[r'$a$',r'$b$'],size=10)
    l.set_yticks([0,2,4,6,8] if max(obj)>7.1 else [0,2,4,6])
    l.text(1.08,5.75,r'$H_h(v)$',color=blue,fontsize=11,ha='center')
    l.text(3.48,2.65,r'$G_h(c,v)$',color=teal,fontsize=10.5,ha='center')
    l.text(5.12,-.15,r'Slope $2Kc$',fontsize=8.4,ha='center',color=orange)
    r.set(xlim=(0,7.15),ylim=(-.84,7.55),xlabel=r'State $x$')
    r.set_xticks([0,c,7],['0',r'$c\approx3.295$','7'])
    r.set_yticks([a,b],[r'$a$',r'$b$'],size=10)
    r.axhspan(a,b,facecolor=pale,zorder=0)
    for i,ends in enumerate([(0,c),(c,7.15)]):
        x=np.linspace(*ends,100); r.plot(x,branch(p,i,x),lw=1.85,c=blue)
    r.plot([c,c],[a,b],lw=.9,ls=(0,(2.4,2.4)),color=axis)
    r.scatter(c,a,s=18,facecolor='white',edgecolor=blue,lw=1.1,zorder=5)
    r.scatter(c,b,s=18,facecolor=blue,edgecolor=blue,lw=1.1,zorder=5)
    r.text(1.52,3.25,'Skipped\nsignals',color=teal,ha='center',va='center',fontsize=8.7)
    r.text(5.4,3.25,r'$b-a\approx6.335$',color=blue,ha='center',va='center',fontsize=10)
    save(fig,'support')
def exchange():
    # Schematic in centered quantile coordinates, t is one unit horizontally.
    fig,axs=panels(['(a)  Increasing assignment','(b)  Exchange of equal probability masses'],
                   height=1.78,left=.051,wspace=.225,bottom=.265,top=.815)
    for j,ax in enumerate(axs):
        ax.set(xlim=(-2,2),ylim=(-.65,4.18),xlabel=r'Centered quantile $F_X(x)-F_X(c)$')
        ax.set_xticks([-1,0,1],[r'$-\delta$',r'$0$',r'$\delta$'],size=9.5)
        ax.set_yticks([.57,3.08],[r'$a_c$',r'$b_c$'],size=9)
        for x in [0.57,3.08]:
            ax.axhline(x,lw=.62,color=grid,ls=(0,(3,3)))
        for x in [-1,0,1]:
            ax.axvline(x,lw=.68,color=axis,ls=(0,(2,3)))
        ax.axvspan(-1,0,color=pale if not j else light,lw=0)
        ax.axvspan(0,1,color=light if not j else pale,lw=0)
        for a,b,c,dx,offset in [(-2,-1,blue,0,.57),(1,2,blue,0,3.08),
                               (-1,0,teal,j,.57),(0,1,orange,-j,3.08)]:
            x=np.linspace(a,b,50)
            y=offset+.37*x+.043*x*x
            ax.plot(x+dx,y,lw=1.85,color=c)
            ax.scatter([a+dx,b+dx],[y[0],y[-1]],s=13,linewidths=.95,edgecolors=c,
                       facecolors=[c,'white'],zorder=6,clip_on=False)
        for col,x in [(teal,j-.5),(orange,.5-j)]:
            ax.text(x,1.79,r'$\delta$',ha='center',va='center',color=col,fontsize=11.5)
    save(fig,'exchange')
def scale():
    fig,(l,r)=panels(['(a)  Gaussian observations','(b)  Leading normalized cost'],2.03,
                      left=.042,right=.982,wspace=.27,bottom=.24)
    d=3.7; x=np.linspace(-3,d+3,481)
    y1=phi(x); y2=phi(x-d)
    l.fill_between(x,0,np.minimum(y1,y2),color='#80B9B4',linewidth=0)
    l.plot(x,y1,c=blue,lw=1.55); l.plot(x,y2,c=orange,lw=1.55,ls=(0,(4,1.5)))
    l.set(xlim=(-3,d+3),ylim=(0,.465),xlabel=r'Observation $y$')
    l.set_yticks([]); l.spines['left'].set_visible(False)
    l.set_xticks([0,d/2,d],[r'$0$',r'$d/2$',r'$d$'],size=10)
    l.text(-.55,.43,r'$\varphi(y)$',color=blue,ha='center',fontsize=10)
    l.text(d+.65,.43,r'$\varphi(y-d)$',color=orange,ha='center',fontsize=10)
    l.annotate(r'$2Q(d/2)$',xy=(d/2,.039),xytext=(d/2,.284),ha='center',fontsize=9.6,
               color=teal,arrowprops={'arrowstyle':'->','lw':.85,'color':teal,'shrinkB':2})
    # E dist(beta*Z,4Z)^2 from the Fourier series of the periodic square.
    beta=np.linspace(.09,3.,350)
    n=np.arange(1,130)[:,None]
    y=4/3+16/np.pi**2*((-1.)**n/n**2*np.exp(-.125*np.pi**2*(n*beta)**2)).sum(0)
    assert np.max(abs(y[0]-beta[0]**2))<1e-12
    r.set(xlim=(0,3.02),ylim=(0,1.64),xlabel=r'Relative source width $\beta=\sigma/\sqrt{D}$')
    r.set_xticks([0,1,2,3]); r.set_yticks([0,2/3,4/3],['0',r'$2/3$',r'$4/3$'],size=8.4)
    r.axhline(4/3,lw=1,color=axis,ls=(0,(3,2)))
    t=np.linspace(0,1.235,100)
    r.plot(t,t*t,lw=1.25,color=orange,ls=(0,(3,2)),zorder=4)
    r.plot(np.r_[0,beta],np.r_[0,y],c=blue,lw=1.85)
    r.text(.62,1.03,r'$\beta^2$',color=orange,fontsize=11)
    r.text(2.05,.68,r'$M_\sigma(4\sqrt{D})/D$',fontsize=10.3,color=blue,ha='center')
    save(fig,'spacing')
def allocation(j,m,npts):
    p=fitted(j); pieces=[]
    for i,l in enumerate(p['cuts'][:-1]):
        if l>37:break
        x=np.linspace(l,p['cuts'][i+1],npts)
        r=(j/10)**2*phi(x/5)/5*branch(p,i,x,2)**2/branch(p,i,x,1)
        assert r.min()>=0
        pieces.append((x,r**.2))
    mass=np.array([np.trapezoid(y,x) for x,y in pieces])
    weight=mass**5
    n=np.ones(len(pieces),dtype=int)
    for _ in range(m-len(n)):
        n[np.argmax(weight*(n.astype(float)**-4-(n+1.)**-4))]+=1
    return n,weight,pieces
def projection():
    with (base/'bounds.csv').open() as file:
        cost={(int(row['k_times_10']),row['quantity']): (float(row['lower']),float(row['upper']))
              for row in csv.DictReader(file)}
    series={}
    with (root/'checks'/'leading_cost.csv').open('w',newline='') as file:
        writer=csv.writer(file,lineterminator='\n')
        writer.writerow(['k','m_per_side','allocation','prediction','lower','upper','abs_relative_error_percent'])
        for j in range(1,6):
            for m in budgets:
                n,*_=allocation(j,m,6001)
                nd,w,_=allocation(j,m,60001)
                np.testing.assert_array_equal(n,nd)
                pred=(w/n.astype(float)**4).sum()/360.
                lo,hi=cost[j,f'P{m}_minus_fit']
                actual=(lo+hi)/2
                assert lo>0
                err=100*abs(pred/actual-1)
                if m==360:assert max(abs(pred/lo-1),abs(pred/hi-1))<.007
                series[j,m]=(pred,actual)
                writer.writerow([j/10,m,' '.join(map(str,n)),f'{pred:.11e}',lo,hi,f'{err:.6f}'])
    fig,(left,right)=panels(['(a)  Affine pieces per branch, $k=0.2$','(b)  Loss due to affine projection'],
                              2.04,left=.064,wspace=.36,bottom=.235,right=.978)
    counts,weights,parts=allocation(2,360,60001)
    assert list(counts)==[38,144,111,51,14,2]
    norm=360/(weights**.2).sum()
    for i,((x,y),count) in enumerate(zip(parts,counts)):
        col=blue if i%2==0 else teal
        left.fill_between(x[::60],0,norm*y[::60],color=('#DBE5EE' if i%2==0 else pale))
        left.plot(x[::60],norm*y[::60],lw=1.12,color=col)
        left.axvline(x[-1],lw=.6,color=axis,ls=(0,(2,2)))
        left.text(x.mean(),max(4.2,(norm*y).max()+1.6),str(count),ha='center',size=8.1,color=col)
    left.set(xlim=(0,40.6),ylim=(0,1.24*max(norm*y.max() for x,y in parts)),xlabel='State $x$')
    left.set_xticks(range(0,41,10));left.set_yticks([0,10,20,30])
    ms=np.array(budgets)
    for j,col,marker,dy in [(4,orange,'s',3.05),(2,blue,'o',3.05),(1,teal,'^',3.05)]:
        pred,meas=np.array([series[j,m] for m in ms]).T
        right.plot(ms,pred,lw=1.4,color=col)
        right.plot(ms,meas,ls='none',marker=marker,markersize=4.5,markerfacecolor='white',mew=1.1,mec=col)
        right.text(245,np.sqrt(meas[1]*meas[2])*dy,f'$k={j/10:.1f}$',color=col,fontsize=9.1)
    right.set_xscale('log',base=2);right.set_yscale('log')
    right.set(xlim=(74,870),ylim=(5e-21,2.2e-11),xlabel=r'Pieces per half-line $m$')
    right.set_xticks(ms,list(map(str,ms)));right.set_yticks([1e-20,1e-17,1e-14,1e-11])
    right.minorticks_off()
    save(fig,'allocation')
def resources():
    # Local models. The actual constants, including the weights, are in Section 5.
    fig,axs=plt.subplots(1,3,figsize=(6.46,1.66))
    fig.subplots_adjust(left=.035,right=.976,top=.77,bottom=.265,wspace=.24)
    for ax,title in zip(axs,['(a)  One signal value','(b)  Bounded gain','(c)  One affine piece']):
        ax.set_title(title,loc='left',size=9.1,pad=7)
        ax.set(xticks=[],yticks=[],xlim=(-1.12,1.12),ylim=(-.04,1.17))
        for sp in ax.spines.values():sp.set_visible(False)
    def dim(ax,lo,hi,label,level=-.035):
        ax.annotate('',(hi,level),(lo,level),arrowprops=dict(arrowstyle='<->',lw=.8,shrinkA=0,shrinkB=0,color=axis))
        ax.text((hi+lo)/2,level-.075,label,ha='center',va='top',size=10,clip_on=False)
        for t in [lo,hi]:ax.plot([t,t],[level,.10],color=axis,lw=.58)
    x=np.linspace(-1,1,250)
    for ax,curve,approx in ((axs[0],.62+.42*x,.62+0*x),
                           (axs[2],.37+.47*x+.32*x**2,.37+.47*x+.32/3)):
        ax.fill_between(x,curve,approx,color=light)
        for t in [-1,1]:ax.plot([t,t],[.1,1.14],c=grid,lw=.85,ls=(0,(2,2)))
        ax.plot(x,curve,color=blue,lw=1.65)
        ax.plot(x,approx,c=orange,lw=1.45,ls=(0,(4,1.7)))
        dim(ax,-1,1,r'$\ell$')
    ax=axs[1]
    dx=.39
    ax.plot([-1,0],[.16,.16],color=blue,lw=1.7)
    ax.plot([0,1],[1.02,1.02],color=blue,lw=1.7)
    ax.plot([-dx,dx],[.16,1.02],lw=1.55,color=orange,ls=(0,(4,1.7)))
    ax.plot([0,0],[.16,1.02],lw=.65,color=blue,ls=':')
    ax.plot([dx,dx],[.1,1.02],c=axis,lw=.6,ls=(0,(2,3)))
    ax.plot([-dx,-dx],[.1,.16],c=axis,lw=.6,ls=(0,(2,3)))
    ax.text(-.62,.82,r'$1+L$',color=orange,ha='center',size=10.5)
    ax.annotate('',xy=(-.06,.52),xytext=(-.51,.79),arrowprops=dict(arrowstyle='->',color=orange,lw=.75))
    ax.annotate('',xy=(.86,1.02),xytext=(.86,.16),arrowprops=dict(arrowstyle='<->',color=blue,lw=.78))
    ax.text(.68,.55,r'$g$',ha='center',size=11,color=blue)
    dim(ax,-dx,dx,r'$g/(1+L)$')
    save(fig,'resources')

if __name__=='__main__':
    supporting()
    exchange()
    scale()
    resources()
    projection()

