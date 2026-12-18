# A Constructive Solution to Witsenhausen’s Counterexample

**Working manuscript · v14**

How can we construct a pair of globally optimal control laws when the first controller can use its action to communicate with the second? We study the original scalar Gaussian problem. We also ask how the geometry of an optimal signal determines the cost of implementing it with finitely many signal values, bounded gain or a fixed number of affine pieces.

## Verification and research records

- [Lean 4 sources, theorem index and build instructions](../Lean/) cover the construction, the structure of optimal signals and the cost of implementation. See the [independent rebuild on a second machine](../Lean/reproduction/).
- [OpenTimestamps records](../timestamps/) identify earlier drafts by their SHA-256 digests.
- [Witsenhausen leaderboard](https://witsenhausen.org/leaderboard.html) reports the performance of submitted numerical controllers.

At the classical parameters, the computer-assisted argument in Section 6 gives a sharper lower bound than the unconditional Lean result. The [formalization guide](../Lean/#what-has-been-proved-in-lean-at-the-classical-parameters) lists the additional hypotheses for the 24-decimal interval and the action estimates.
