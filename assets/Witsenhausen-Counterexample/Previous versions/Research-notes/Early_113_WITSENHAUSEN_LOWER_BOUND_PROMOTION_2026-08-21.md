# Scalar Witsenhausen lower-bound promotion — 2026-08-21

## Promoted global theorem

For the canonical scalar problem

`K = 1/25`, `X ~ N(0,25)`, `Z ~ N(0,1)`,

the computer-assisted lower bound is promoted to

\[
\boxed{J^*>0.1250716268353334}.
\]

The displayed decimal is the exact rational

`625358134176667/5000000000000000`.

The independently reconstructed 256-bit Arb enclosure is

`[0.1250716268353334128386752210630185042180647622175055765555690365082198694689 +/- 4.69e-77]`.

The safe rational lies strictly below the enclosure's lower endpoint. The
target-specific promotion manifest records a conservative textual-interval
margin greater than `1.2838675221063e-17`.

The preceding global theorem was

`625356669332917/5000000000000000 = 0.1250713338665834`.

The exact gain is therefore

\[
\frac{3}{10240000}=0.00000029296875.
\]

An intermediate target `1241/10000` was also fully promoted and independently
replayed at `0.1250714803509584`; it is superseded by the result above.

## What changed in the proof

In r32 child 0, the two ternary genie classes `(107,118,124)` and
`(116,123,126)` are replaced by the single six-rank class
`(107,116,118,123,124,126)`. Coarsening the decoder's genie information is in
the valid lower-bound direction. The new directed q6 certificate raises the
conditional target from `31/250` to

`621/5000 = 1242/10000`.

The modified child remains a complete partition: 40 q3 classes plus one q6
class. It is paired with untouched child 1 and selected only through a complete
parent-0 maximum. The previously certified exact panel in child 28 is paired
with untouched child 29 and selected only through a complete parent-14
maximum. The final merger selects exactly one complete value for each of the
16 parents, evaluates both summation orders, and adds the unchanged binary tail
exactly once. No difference of lower bounds receives theorem credit.

The conditional target increment enters the absolute bound with exact weight
`6/4096`, explaining the gain

\[
\frac{6(621/5000-31/250)}{4096}=\frac{3}{10240000}.
\]

## Release gates

All of the following passed:

1. A complete 243-root directed primary production at target `621/5000`.
2. A pinned independent exact-set, disjointness, volume, and accounting audit.
3. A separate complete 243-root producer replay.
4. Exact primary/replay equality after removing only wall-clock fields and the
   explicitly timing-derived row digest.
5. A fresh 256-bit absolute whole-parent merger with the child-28 panel.
6. A byte-identical independent merger replay.
7. The 39-gate hostile static scope audit of the merger source and frozen
   dependencies.
8. A target-specific promotion manifest that independently checks the exact
   endpoint, the old-theorem comparison, all path/hash relationships, the
   whole-parent choices, the 16-parent ledger, the single tail, and zero
   difference credit.

The primary production used 243 exact roots, with no pending or failed roots.
The maximum split count was `180684`, below the frozen cap `240000`. The two
hard roots were:

| root | splits | evaluations |
|---:|---:|---:|
| 18 | 58,023 | 116,047 |
| 162 | 180,684 | 361,369 |

The independent replay reproduced both hard-root certificates exactly.

## Frozen theorem artifacts

| Artifact | SHA-256 |
|---|---|
| q6 primary result | `5768144198cfd23a40554a9baa541c9a505c350e2c97a0d821c616e61dc6b697` |
| q6 primary audit | `8fac1a1bdc428adce3c6315a778138150f840f3fb14f60a99b09cc16d59f5ca0` |
| q6 full replay | `5fdfe2ac147656fca1c964fe29c7b07059c682a09f8c5b2c3ebd878b0a847924` |
| q6 replay audit | `1490a2024388e66afc9051b4241efcb8dd29940187a3c692229676b5a04dfb1f` |
| q6 primary/replay comparison | `e6627ffb78d65c0c5ef3a8b0c508b2ccc67517e9ee69b7f9ae38e8a676589dc6` |
| absolute merger | `1c5e9939945ab6f99802231bba70df1a8c76832a42dea71b0c0f40cc795fd5f1` |
| byte-identical merger replay | `1c5e9939945ab6f99802231bba70df1a8c76832a42dea71b0c0f40cc795fd5f1` |
| target-specific promotion manifest | `d7327a12d4fbef2c1d882d1138a98fd35e33f1a1a0707b363090fc5ad1caacf4` |
| promotion-manifest auditor | `bf93cafa0caaccd7c7d4f5eeb39bb6b193b2b203e20399feebe75b844786a349` |
| hostile static merger audit, 39 gates | `5bd771bf3ccade283d2de29ed5358ecb6e00b1383f1bc2c4f842cbab0dc45481` |
| q6 runner | `ac2ef770fd7e367cd22e166fee0de1bf0dc04518a8324f7367b2084f2e5d9d28` |
| q6 verifier | `f19f6677b8a4410159b9bc01d78f66c42d350fc1477a3b9dcc1ca00f18935360` |
| q6 wrapper | `302c99258a226f73decbc943b7ef4e25a7544fe0dd97538e2e5239ceb75f1b3b` |
| absolute merger source | `bd5e924fc7ac74c280decab9c8c32f27760200dc8a385f7c86b473f301b07e07` |

## Additional certified structural progress

The formerly incomplete oriented-tail spread-monotonicity lemma is now closed
on

`g in [6,9]`, `rhoL,rhoR in [0,23/100]`

for both natural weight pairs used by the five-block all-stop chart. The new
adaptive directed run retained the 70,357 already passing pre-tail boxes,
re-covered all 8,993 tail roots, and found exactly 448 failed tail parents
(731 scalar derivative cases). One octasection produced 3,584 children, all
of which passed. The disjoint terminal cover has 82,486 leaves, and its tail
volume identity is exact:

`8545 + 3584/8 = 8993`.

The first independent accounting audit and its replay are byte-identical. A
full numerical producer replay also agrees outside its permitted timing fields.
This gives theorem credit to the stated spread lemma, not by itself to a new
global Witsenhausen endpoint.

| Spread artifact | SHA-256 |
|---|---|
| directed adaptive result | `3059b081edb2a7e9dd96a514310dba8785fffa180c8104aa990db3054c728c1e` |
| exact accounting audit | `fac80008bc64d80e66f5d6b1bf53ba924298ed58ecd93a4891ff504616f72f01` |
| byte-identical accounting-audit replay | `fac80008bc64d80e66f5d6b1bf53ba924298ed58ecd93a4891ff504616f72f01` |
| full numerical producer replay | `aebb018893766f421672031a808e682e1f86c224e3fd1a86de539641d7568eb1` |
| replay accounting audit | `fac80008bc64d80e66f5d6b1bf53ba924298ed58ecd93a4891ff504616f72f01` |
| primary/replay comparator audit | `19da1382e68143ed490231a9a884b41cf418496f612fe5d823d000078117af38` |
| adaptive producer | `4a73db79d0bb650a59efae2e4dac97df2c8f74392afd4136a76f7332cc4afa57` |
| accounting verifier | `da1190c6b74c72d59f3b40a46469236bde4e9ec6611c78f37edc47b1a1355aa5` |
| replay comparator | `9d52e4aa155d748fd89311197dcd95c7824a3af30ec97a648fc443fd21c5edf4` |

## What is not yet proved near 0.165

The August 20 values around `0.165`--`0.167` are not global lower-bound
theorems. The new spread certificate removes one genuine blocker, but the
remaining scope gaps are substantial:

- The four-gap support complement still exists only as binary64/SLSQP
  screening over 80 status patterns. Its aligned-compander floating minimum is
  `0.1678149326073972`; an outward-rounded global branch-and-bound proof and a
  coercive large-gap tail are still required.
- The 31 non-all-stop first-level action cells remain uncertified as whole
  cells. Their strongest fixed-q5 floating census has minimum
  `0.1664012830201485` at singleton mask 4, while current directed certificates
  cover only small local orthotopes.
- Even a complete five-block all-stop theorem would cover one stop cell, not
  the entire action space or an infinite-depth continuous split tree.
- The unequal-weight compander route cannot assume action ordering without a
  proof, and its 1540-atom aligned source still needs a formal refinement link
  to the 1536-atom Wasserstein transfer artifact.

The clean next moves are therefore:

1. Certify the 80-pattern four-gap complement with directed scalar envelopes
   and an explicit large-gap tail.
2. Certify the three reflection-unique singleton split branches (masks 1, 2,
   and 4) using directed Hessian/KKT neighborhoods plus a PSD pair-panel cover
   of the remaining fixed-q5 sublevel basin.
3. Only after those finite cells close, supply the recursive/infinite-depth
   residual theorem needed to turn the continuous dyadic route into a global
   policy cover.

## Proof discipline retained

Only complete-child or complete-parent selections are credited under one
compatible global multiplier. No oddness, continuity, KKT, locality, or global
policy form is assumed. No baseline-plus-change subtraction is credited.
Capped leaves receive no implicit credit, both summation orders are checked,
and the disjoint tail is added once.
