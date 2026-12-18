# The first suffix comparison

This note specifies the inequalities behind `outer.cpp` and the changes in `enter.cpp`. The notation is that of the accompanying geometry proof. Let f, Q be the density and upper tail of N(0,25), φ the standard Gaussian density, and K=.04. The fitted receiver is h. Write R for the risk as a function of the signal and m for the minimized row cost. Translate by the first exterior center a when measuring signal and observation displacements. Let G(t) be the inverse on [0,.972] of d+.19ω sin(ωd)/.08 for t up to 4.2, with ω²=2/.765.

## Justifying the cut

The branch at a lasts at least through offset 1.5. Compare .16+.04·1.5² with .35 and with .036(4.6−1.5)² and .16+.033(4−1.5)². Place the cut r at the end of this branch or at a+4.2, whichever occurs first. At each offset q through this cut a different minimizing signal a+d would have d≥0 by order,

    V = R(a+d) ≤ .16 + Kd(8.4−d),    R'(a+d) = .08(q−d).

For d up to 1.1, V≥.35 would give .19 < (.35−V)cos(ωd)+.08(q−d)sin(ωd)/ω. Bound the right side by .08·4.2·.5 for d≤.5, by .08·3.7/ω up to π/(2ω) and by .132·.21+.08(4.2−.971)/ω thereafter. Every bound is strictly below .19. Hence the signal is in the same low component and cannot be distinct by strict convexity. The tilted and binary tests exclude [1.1,3.2]. They also preclude a continuous exit through the component boundary, since the branch has displacement at most G(4.2)<.72. A genuine exit therefore has a second minimizer, found by right limits, with d>3.2. By comparison with the center, d≤q+sqrt(q²+4)<9.

## Comparing with a single replacement signal

Set q=r−a, s=X−r conditional on X>r. Let P be the observation density of the retained population X≤r divided by its complement's probability Q(r), and H its own posterior mean. Both use translated coordinates. Let L be the integral of P(y)(h(a+y)−a−H(y))². At the optimum, for every trial v used on the whole removed population,

    E m(r+s) + L ≤ K E(v−q−s)² + ∫ P φ_v (v−H)²/(P+φ_v),

where φ_v(y)=φ(y−v). Indeed keep the retained signals and fit the receiver anew. Subtract the retained effort and the fitted retained loss from both costs, then divide by Q(r).

At the artificial cutoff use m(r+s)≥(sqrt(.036)q−.2s)₊² by Lipschitz continuity of sqrt(m). At a genuine exit put D=d−q. At a later row the signal is at least a+d by order. Bound m(r+s) from below by minimizing K(D+u−s)² plus the largest available lower bound on R(a+d+u) over u≥0. The bounds are zero, V−Ku(2D+u) from optimality at the cut, the oscillator bound

    .35 + (V−.35)cos(ωu) − .08D sin(ωu)/ω       for 0≤u≤1.94,

and the binary bound [u²I(u,ν)−V]/ν for ν>0. Here I is the integral of φ·νφ_u/(φ+νφ_u). It decreases in u because a smaller binary separation can be realized by attenuating the observation and adding independent noise. The admissible ν are exp(.35j) for integers j from −21 to 8. The code uses widths .01 on u∈[0,5] and the effort bound alone beyond 5.

An outgoing trace also forces a loss on the retained group. Add λV to L, restrict observations to y≥1 and complete a square. Since H≤G(q),

    L ≥ (d−G(q))² ∫_{y≥1} P λφ_d/(P+λφ_d) − λV.

For a cell with lower endpoints a₀,q₀, let M=[Q(a₀−2.5)−Q(a₀+q₀)]/Q(a₀+q₀). On offsets x in [−2.5,q₀] the weight f(a+x)/Q(a+q) is at least its value at the lower endpoints by the increasing Gaussian hazard. Set β to the average upper bound on G((−x)₊) under these lower weights, rounding positive arguments upward to tenths. Convexity of φ on [1,∞) gives P(y)≥M φ(y+β). With λ=Mν the resulting lower bound is

    M[(d−G(q))² (I(d+β,ν)−ν Q(5(d−1))) − νV].

Take the larger of this expression and zero. For the normal source integration, m(x)−Kx² is concave. Interpolating m at step .1 needs a debit at most .0001. The density f(r+s)/Q(r) is log concave in r since Q(r)/f(r) is an integral of exponentials of affine functions. Use the smaller endpoint value at each knot. Paired triangular hats have weight at least .1(1−1/30000) times this lower density. At s=8 use a half weight. At s=0 use .5(1−.023) of the full weight by integrating the linear exponential lower bound with r≤15.6. Discard s>8. The artificial and far-center lower functions have the same interpolation bound.

## Bounding the replacement cost

Use v=6.74+.36(q₊−3)+.025(a₊−4), where plus denotes the upper cell endpoint. The conditional excess s decreases stochastically as r increases. Bound the left squared part of v−q−s at q₀,r₊ and the right squared part at q₊,r₀. The Gaussian expressions follow by integrating xf(x)=−25f'(x).

On an observation interval [y,y+δ] in [1.5,14], let B be the largest value of φ_v. An upper bound A for P is the sum of the following terms, divided by Q(a₊+q₊).

* Use 150φ(y+5.59) for the prefix preceding the incoming jump.
* Use [Q(a₊−4.1)−Q(a₊)]φ(y) for the negative offsets on this branch.
* For each interval [l,t] of width .1 or less partitioning [0,q₊], use [Q(a₊+l)−Q(a₊+t)]φ(y−G(t)).

These are upper bounds by the same Gaussian hazard ordering. The deficit of H below −.62 can only come from earlier signals. It is at most 5.59φ(y+5.59)/(φ(y)[Q(a)−Q(a+q)])<.001 since Q(11.4)−Q(12.9)>.005. Thus the integrand is bounded by (v+.621)²AB/(A+B). If θ=vB/(A+B)≥max(.5,2/y), test the common estimate θ instead. For a positive prefix signal below .72 its squared distance to θ is at most θ². For a negative displacement u the product (θ−u)²φ(y'−u) increases in u for y' in the observation cell. The factor 150 covers the far prefix since (1+5.59/.5)²<150. This gives the improved upper bound v²AB/(A+B). The two omitted tails use |H(y)|≤2|y|+20, by the prior second moment and the fact that Gaussian tilting cannot increase expected squared distance to the observation. For l=v−1.5 and l=14−v use φ(l)(3600/l+240/l²+8/l³).

After excluding a bad exit, b is the center of the outgoing low component. If b−a≥8.30, the future row cost is at least .036(8.30−q−s)₊² by the component comparison and order. The resulting contradiction uses L≥0 only.

After the radius refinement, `enter.cpp` replaces 2.5 and 4.1 by 2.7 and 4, the upper displacements by .042 times the source offset magnitude, the prefix risk-test radius by .175, and the trial deficit .621 by .176. All other changes are recorded in the main note.
