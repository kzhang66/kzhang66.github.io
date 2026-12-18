"""Run python plot.py with NumPy, SciPy and Matplotlib in any directory.
Inputs are the fitted Chebyshev coefficients and the 400-level implementation.
The result is a numerical illustration at k=1/5, sigma=5 and unit noise.
"""
from pathlib import Path
import json
import numpy as np
from numpy.polynomial.chebyshev import chebval, chebder
from scipy.integrate import cumulative_simpson
from scipy.special import ndtr
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle, ConnectionPatch
from matplotlib.lines import Line2D

base = Path(__file__).resolve().parent
fit = json.loads((base/'fresh.json').read_text())
table = json.loads((base/'signal400.json').read_text())
cuts, coeff = np.asarray(fit['cuts']), np.asarray(fit['coef'])
bounds, values = np.asarray(table['cuts']), np.asarray(table['levels'])
assert coeff.shape == (9, 17) and table['method']=='density'
assert len(bounds)==399 and len(values)==400
assert np.allclose(-bounds[::-1],bounds) and np.allclose(-values[::-1],values)
assert np.all(np.diff(bounds)>0) and np.all(np.diff(values)>0)
a,b = cuts[1:3]
j,k = np.searchsorted(bounds,[a,b])
assert bounds[j]==a and bounds[k]==b and k-j==91
mesh = bounds[j:k+1]
samples = values[j+1:k+1]
lo,hi = chebval(np.array([-1.,1.]),coeff[1])
jump = lo-chebval(1.,coeff[0])
slope = (hi-lo)/(b-a)
print("x interval",a,b,"signal endpoints",lo,hi)
print("jump",jump,"rise",hi-lo,"secant slope",slope)
print("cells",len(samples),"first and last widths",np.diff(mesh)[[0,-1]])
def curve(x):
    return chebval((2*x-a-b)/(b-a),coeff[1])

# Reproduce the integer allocation and the centroids on the highlighted branch.
z = np.linspace(-1.,1.,16385)
weights = []
for m in range(5):
    left,right = cuts[m:m+2]
    x = left+(z+1)*(right-left)/2
    deriv = chebval(z,chebder(coeff[m]))*2/(right-left)
    assert deriv.min()>0
    mass = cumulative_simpson(np.cbrt(deriv*np.exp(-x*x/50)), x=x, initial=0.)
    weights.append(mass[-1])
    if m==1:
        np.testing.assert_allclose(np.interp(np.linspace(0,mass[-1],92),mass,x),mesh,atol=1e-11,rtol=0.)
assign = np.ones(5,dtype=int)
for i in range(195):
    delta = np.asarray(weights)**3*(1./assign**2-1./(assign+1)**2)
    assign[np.argmax(delta)]+=1
assert list(assign)==[60,91,39,9,1]
centroids = -5*np.diff(np.exp(-mesh**2/50)/np.sqrt(2*np.pi))/(-np.diff(ndtr(-mesh/5)))
np.testing.assert_allclose(curve(centroids),samples,atol=2e-12,rtol=0.)

navy,orange,teal = '#1A3852','#B74714','#007D77'
text,axis,grid='#142F43','#657884','#DBE4E8'
plt.rcParams.update({'font.size':9,'font.family':'DejaVu Sans','mathtext.fontset':'stix',
    'text.color':text,'axes.labelcolor':text,'axes.edgecolor':axis,'axes.linewidth':0.65,
    'xtick.color':text,'ytick.color':text,'xtick.labelsize':8,'ytick.labelsize':8,
    'xtick.major.width':.55,'ytick.major.width':.55,'xtick.major.size':2.7,'ytick.major.size':2.7,
    'pdf.fonttype':42,'path.simplify':False,'axes.unicode_minus':True})
fig,(ax,bx) = plt.subplots(1,2,figsize=(6.46,2.32))
fig.subplots_adjust(left=.083,right=.985,top=.844,bottom=.208,wspace=.29)
for panel in [ax,bx]:
    panel.spines[['right','top']].set_visible(False)
    panel.set_axisbelow(True)
    panel.grid(axis='y',color=grid,lw=.55)
    panel.set_xlabel(r'Initial state $x$',labelpad=2.1)
    panel.tick_params(pad=2)
ax.set_title('(a)   Fitted signal',loc='left',size=9.6,weight='medium',pad=7)
bx.set_title('(b)   One branch and its 91 cells',loc='left',size=9.6,weight='medium',pad=7)
ax.set(xlim=(-15.2,15.2),ylim=(-15.8,15.8),xticks=np.arange(-15,16,5),yticks=[-12,-6,0,6,12])
ax.set_ylabel(r'$\widehat s(x)$',labelpad=1,fontsize=11)
ax.axvspan(a,b,color='#FCEEE5',zorder=0)
for piece in range(3):
    x=np.linspace(cuts[piece],cuts[piece+1],150)
    y=chebval(np.linspace(-1,1,len(x)),coeff[piece])
    for sign in [-1,1]:
        col=orange if piece==1 and sign>0 else navy
        ax.plot(sign*x,sign*y,color=col,lw=1.9,solid_capstyle='butt')
ax.annotate('',xy=(a,lo-.12),xytext=(a,lo-jump+.12),
            arrowprops=dict(arrowstyle='<->',lw=.8,color=axis,shrinkA=0,shrinkB=0,mutation_scale=7))
ax.text(a-.75,lo-jump/2,'Jump %.3f'%jump,ha='right',va='center',size=8.2)
bx.set(xlim=(3.1,10.14),ylim=(6.437,6.704),xticks=[4,6,8,10],yticks=[6.45,6.50,6.55,6.60,6.65,6.70])
bx.yaxis.set_major_formatter('{x:.2f}')
def branch(panel,w1,w2):
    x=np.linspace(a,b,500)
    panel.stairs(samples,mesh,baseline=None,color=teal,lw=w1,zorder=3)
    panel.plot(x,curve(x),color=orange,lw=w2,zorder=4)
branch(bx,.9,.95)
bx.legend([Line2D([],[],color=orange,lw=1.25),Line2D([],[],color=teal,lw=1.25)],
          ['Fitted signal','400-level policy'],loc='lower right',bbox_to_anchor=(1.0,.06),
          frameon=True,facecolor='white',edgecolor='none',framealpha=1.,fontsize=7.7,borderaxespad=.2,handlelength=1.55,handletextpad=.5)
ix=bx.inset_axes([.075,.559,.402,.389])
x0,x1=mesh[[69,76]]
y0,y1=curve(x0)-.002,curve(x1)+.002
print('inset',x0,x1,y0,y1)
ix.set(xlim=(x0,x1),ylim=(y0,y1),xticks=[],yticks=[])
branch(ix,1.2,.95)
for spine in ix.spines.values():
    spine.set_color(axis)
    spine.set_linewidth(.6)
bx.add_patch(Rectangle((x0,y0), x1-x0,y1-y0,fill=False,lw=.62,edgecolor=axis,zorder=5))
bx.add_artist(ConnectionPatch(xyA=(x0,(y0+y1)/2),coordsA=bx.transData,
              xyB=(1,.5),coordsB=ix.transAxes,color=axis,lw=.55,linestyle='--',zorder=6))
fig.savefig(base/'branches.pdf',metadata={'Title':'Fitted signal and its 400-level approximation','CreationDate':None})
