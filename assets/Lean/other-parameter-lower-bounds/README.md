# Lower bounds for other parameter settings

Kaiqing Zhang · AI-assisted · Based on our paper [*A Constructive Solution to Witsenhausen’s Counterexample*](../README.md)

These Lean proofs bound the optimal cost from below at four values of k with σ = 5. Every decimal in the table denotes an exact rational number.

| k | Strict inequality | Lean theorem |
|---|---|---|
| 0.1 | J* > 0.0523036481898 | [`ContactsV3.Hats.Check.strict_k1`](C3ProfResult.lean) |
| 0.3 | J* > 0.3127834805198 | [`ContactsV3.lower3`](bridge/src/C3Closed.lean) |
| 0.4 | J* > 0.4739682537791 | [`ContactsV3.lower4`](bridge/src/C3Closed.lean) |
| 0.5 | J* > 0.6353741076769 | [`ContactsV3.lower5`](bridge/src/C3Closed.lean) |

## What the bounds cover

Let X and Z be independent centered Gaussians with variances 25 and 1. Write S = X + f(X). The optimal cost is the infimum of the expectation of

    k² f(X)² + (S − g(S + Z))²

over all measurable real functions f and g. The [Lean definition](bridge/src/LBExpected.lean) takes the infimum in the extended nonnegative reals. The conclusions use its real value. They impose no symmetry or jump count on either controller.

For k = 0.1 the proof combines a price bound, finite transfers, area estimates and grid inequalities. The [download](parts/README.md) contains all 12,804 project modules for this calculation. The top-level copy of C3ProfResult.lean matches the endpoint in the archive.

The [finite row proofs](rows/README.md) and [analytic argument](bridge/README.md) handle the other three cases. Each coefficient has eight row certificates. The [classical input](bridge/src/C3Classic.lean) uses just the lower inequality of Theorem 6.1 at k = 0.2 and σ = 5. The [comparison](bridge/src/C3Chain.lean) then relates costs at different weights. The proof does not transfer the classical optimal policy to a new parameter.

## Independent reproduction

Use Linux x86-64, Python 3.10 or newer, a C++17 compiler, zstd, Lean 4.19.0 (6caaee842e94) and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Work on a copy of this directory. The large sources and numerical witnesses are [release assets](parts/README.md). The download script verifies each file. Inventory checks and the integer witness generator alone prove no bound.

    python3 -B build.py inventory
    python3 -B parts/fetch.py

For k = 0.1 only, use the download option `--only k1`. Set PATH and LEAN_PATH for the pinned Lean and built Mathlib packages. Exclude existing project objects. Choose fresh build directories outside this source tree.

    python3 -B build.py k1 --work ../replay-k1 -j 1

For the other three bounds, use `--only upper` or the complete download. Obtain the [original v14 Lean sources](../README.md) and [24-decimal update](../24-decimals/README.md). Extract the two directories under PUBLIC and generate the E.19 sources as described in the [bridge instructions](bridge/README.md). Then run

    python3 -B build.py upper --classical PUBLIC --work ../replay-upper -j 1

Use `all` in place of `upper` to build both proofs in separate directories in one run. These are large computations. Set the job count according to the available memory. The component instructions cover parallel, staged and resumable workflows. The 24 integer witnesses determine the finite proof sources, so there is no need to repeat a numerical search.

## Audit

[InspectK1.lean](InspectK1.lean) and [Inspect.lean](Inspect.lean) give the checks for the two import graphs. Each build runs its audit in a separate Lean process. See [results.tsv](results.tsv) for the four exact thresholds and declarations, and [the audit report](audit.md) for the scope of the replay. The only permitted axioms are `propext`, `Classical.choice` and `Quot.sound`.

OpenAI Codex assisted with the mathematical arguments, implementation, Lean checks and preparation of the reproducibility materials.

## Large imports on Linux

The three larger bounds share a final import graph with over 100,000 modules. On systems with a low per-process mapping limit, the standard Lean executable can run out of file mappings during this import. The verification host had a limit of 65,530. The optional [Linux x86-64 launcher](read-olean.c) restricts only hinted, read-only private file mappings with addresses at or above 4 GiB for the launched process. This triggers the [ordinary file-read fallback in Lean 4.19.0](https://github.com/leanprover/lean4/blob/v4.19.0/src/library/module.cpp#L198-L226). No system settings are changed. This trades mappings for more heap memory. It uses the same Lean executable and proof objects.

On a machine with a similar limit, run the following from this directory in a subshell with the pinned toolchain and Mathlib environment already active. The temporary directory must allow execution. The launcher needs permission to restrict its own system calls using seccomp. Sites with sufficiently high mapping limits can use the regular commands above.

```sh
(
  set -eu
  tools=$(mktemp -d)
  export LEAN_BINARY="$(command -v lean)"
  cc -O2 read-olean.c -o "$tools/read-olean"
  printf '%s\n' '#!/bin/sh' 'exec "$(dirname "$0")/read-olean" "$LEAN_BINARY" "$@"' > "$tools/lean"
  chmod 700 "$tools/lean"
  export PATH="$tools:$PATH" MALLOC_MMAP_MAX_=0 MALLOC_ARENA_MAX=2
  ulimit -s 262144
  lean --version
  python3 -B build.py upper --classical PUBLIC --work ../replay-reader -j 1
)
```
