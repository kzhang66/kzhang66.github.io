# Five strict lower bounds for Witsenhausen’s counterexample

Kaiqing Zhang · AI-assisted · Based on our paper [*A Constructive Solution to Witsenhausen’s Counterexample*](../README.md)

[Statement.lean](Statement.lean) gives the entire problem and all five inequalities in 25 lines. It imports only Mathlib. [AllBounds.lean](AllBounds.lean) proves the conjunction `WitsBounds.five : WitsBounds.AllFive`. [Inspect.out](Inspect.out) shows the definitions, individual signatures, joint proof and axiom report.

## Read the statement

For independent centered Gaussians X and Z with variances 25 and 1, write S = X + f(X). The cost is the expectation of

    k² f(X)² + (S − g(S + Z))²

The infimum ranges over all measurable real functions f and g. The nonnegative integral includes infinite costs. Each decimal below is exact. Lean prints the first threshold as `523036481898e-13`, which equals `0.0523036481898`. All inequalities are strict.

| k | Lower bound | Proof in this directory | Input theorem |
|---|---:|---|---|
| 0.1 | 0.0523036481898 | [k1](ConnectPrice.lean) | [ContactsV3.Hats.Check.strict_k1](../other-parameter-lower-bounds/C3ProfResult.lean) |
| 0.2 | 0.166922310095540647682618169 | [k2](ConnectClassic.lean) | [Wits.Gaussian.V14.Final.optimum_digits.1](../24-decimals/) |
| 0.3 | 0.3127834805198 | [k3](ConnectHigher.lean) | [ContactsV3.lower3](../other-parameter-lower-bounds/bridge/src/C3Closed.lean) |
| 0.4 | 0.4739682537791 | [k4](ConnectHigher.lean) | [ContactsV3.lower4](../other-parameter-lower-bounds/bridge/src/C3Closed.lean) |
| 0.5 | 0.6353741076769 | [k5](ConnectHigher.lean) | [ContactsV3.lower5](../other-parameter-lower-bounds/bridge/src/C3Closed.lean) |

For k = 0.2, the connection uses only the lower inequality of Theorem 6.1 at its original parameters. An infinite cost satisfies the lower bound immediately. In the finite case, splitting the nonnegative integral proves the two integrability conditions required by the original theorem. The signal S and receiver g then form an admissible pair.

For the other four cases, [Conversion.lean](Conversion.lean) proves by reflexivity that the objective agrees with [Four.optimum](../other-parameter-lower-bounds/bridge/src/LBExpected.lean). A positive lower bound on its real value rules out infinity, since Lean maps infinity to zero under `ENNReal.toReal`. This lets us state all five bounds in the extended nonnegative reals.

## Check the statement alone

Use Lean 4.19.0 (`6caaee842e94`) with Mathlib `c44e0c8ee63ca166450922a373c7409c5d26b00b`. With Mathlib and its dependencies on LEAN_PATH, run from this directory

    lean -o Statement.olean Statement.lean

This checks the problem definition and the proposition. No project archive is needed for this step.

## Check the proofs

Use the [build instructions for both proof graphs](../other-parameter-lower-bounds/README.md) to obtain the compiled modules. Put their object directories on LEAN_PATH alongside the matching Mathlib environment. They must resolve `W61Final`, `LBExpected`, `C3ProfResult`, `C3Closed` and their dependencies. The [Linux large-import instructions](../other-parameter-lower-bounds/README.md#large-imports-on-linux) apply to the joint proof as well.

    set -e
    export LEAN_PATH="$PWD:$LEAN_PATH"
    ulimit -s 262144
    for m in Statement Conversion ConnectClassic ConnectPrice ConnectHigher AllBounds; do
      lean -j4 -s65536 -o "$m.olean" "$m.lean"
    done
    lean -j4 -s65536 -o Inspect.olean Inspect.lean

To check just the classical connection, build Statement and ConnectClassic and stop there. For k = 0.1, build Statement, Conversion and ConnectPrice. For k = 0.3, 0.4 and 0.5, build Statement, Conversion and ConnectHigher.

## Scope of this check

The author compiled these seven files on Linux x86-64 in a fresh directory. The input consisted of 124,191 distinct dependency objects checked against the two published [module inventories](../other-parameter-lower-bounds/modules.tsv.gz). The shared objects had identical SHA-256 digests. The Linux file-read launcher was used for ConnectHigher, AllBounds and Inspect.

[build.tsv](build.tsv) lists the exit codes and source and object hashes. A separate Lean process imported AllBounds and ran `#print axioms WitsBounds.five` on the conjunction, whose proof uses all five declarations. The output lists only `propext`, `Classical.choice` and `Quot.sound`.

This run reused the underlying proof objects. See the [classical build log](../24-decimals/BUILD-LOG.txt), [classical kernel replay](../double-check/) and [four-parameter audit](../other-parameter-lower-bounds/audit.md) for earlier checks. Independent rebuilding and kernel replay of the full archive remain separate from this check.

OpenAI Codex assisted with the Lean proofs, verification and documentation.
