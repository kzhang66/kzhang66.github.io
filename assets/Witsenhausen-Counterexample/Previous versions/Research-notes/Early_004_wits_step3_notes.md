# Step 3 notes: shared inverse mode + shared slope reweighting

This is the next structural experiment after step 2.

## What changed

Relative to the step-2 family, the new family keeps:

- odd symmetry,
- discontinuity-aware five-well scaffold,
- free boundaries up to `c3`,
- one shared inverse-coordinate mode across `L1,R1,L2,R2,L3,R3`,
- the same exact continuous certifier.

It adds a very small shared slope layer:

- `eta0` rescales the slope on `[0,t1]`,
- `eta_left` rescales left-half slopes across wells with geometric decay,
- `eta_right` rescales right-half slopes across wells with geometric decay,
- `eta_late` rescales the extrapolated later-well scaffold,
- `rho_slope` controls the decay of the slope mode across wells.

I also added an explicit monotonicity check across adjacent positive cells so a downward threshold jump is rejected.

## Warm start used here

The step-3 run was seeded from the **step-2 winner** by appending zeros for the new slope-mode coordinates. That lets us answer the narrow question:

> does coupling a tiny slope reweighting layer to the step-2 inverse/shared mode buy anything on top of the same warm start?

## Local result

Using that seeded step-2 warm start, the coupled family certified:

`0.16692231226648602`

compared with the embedded step-2 seed cost:

`0.16692231249090383`

So the coupled family gained about:

`-2.2441780872911838e-10`

relative to the step-2 seed on this same scaffold, or about:

`-1.4351329014061776e-09`

relative to the extrapolated five-well affine baseline.

## Interpretation

This is a real certified improvement, but it is tiny.
The optimized slope-mode coordinates remain extremely close to zero, so this does **not** look like a missing large slope-reweighting effect.

The most likely interpretation is:

1. the step-2 inverse/shared mode already captures almost all of the live local freedom on this extrapolated scaffold, and
2. the remaining gap probably depends more on the exact later-well geometry / exact internal scaffold than on an additional low-dimensional slope layer.
