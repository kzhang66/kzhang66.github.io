# Finite row proofs for the Gaussian contact bounds

Kaiqing Zhang · AI-assisted · based on our paper *A Constructive Solution to Witsenhausen’s Counterexample*.

These scripts turn numerical witnesses into Lean source for the 24 finite
row problems at k = 0.3, 0.4 and 0.5. Each coefficient has two source
mixtures and four phases. The separate bridge package uses the resulting
integer inequalities in the proofs for Gaussian policies.

## Inputs

Place this directory under `rows/`, the bridge package under `bridge/`
and the 24 compressed integer tables under `certificates/`. Run the commands
from their common parent. Use a little-endian 64-bit Linux machine, a C++17
compiler supporting `unsigned __int128`, Python 3.10 or later, `zstd` and the
official Lean 4.19.0 toolchain at commit `6caaee842e94`. Check that
`lean --version` selects the intended executable.

* `targets.json` identifies each row by key, target integer, input digest
  and Base source digest. It also pins the shared Lean sources in
  `bridge/src/`.
* `inputs/<key>.in` contains only nonnegative integers. The seven header
  values specify the grid. The remaining values give fees, sample masses
  and link costs. The table file `certificates/<key>.bin.zst` expands to
  the corresponding WITSROW2 certificate. A raw `<key>.bin` also works.
  Supply one file per key. Use the original numerical inputs.
* `manifests/<key>.json` gives the SHA-256 digests of the uncompressed
  table, dependency plan and generated V, W and Root modules. A missing
  manifest prevents reconstruction of that row.

## Recreate the sources

For example, generate a single row in a new directory.

    python3 -B rows/rebuild.py sources k5g0p0 --cert certificates --out ROWS

For every row, either stream the bytes through SHA-256 without keeping
the sources, or save the sources for verification. Both modes compare
every generated module with its pinned digest. Repeating a generation
command accepts identical files and rejects conflicting ones.

    python3 -B rows/rebuild.py sources all --cert certificates --check-only
    python3 -B rows/rebuild.py sources all --cert certificates --out ROWS

The planner and page encoder are compiled locally. They require temporary
space for one uncompressed certificate and plan. To choose the temporary
location, pass `--scratch DIR` with an existing directory that allows
execution. Select another compiler with `--cxx g++`. No table search is
needed.

Each row appears under `ROWS/<key>/`. For example, `k3g0p-14` uses the
module prefix `C3RowK3G0PM14`. Base describes the integer inputs. V modules
prove implications for groups of up to 16 pages. W modules check the
connections of up to 128 pages each. Root composes these implications and
proves the target for every legal action list. The planner, the table and
the hashes alone establish no mathematical claim.

## Check with Lean

For a small test, compile the shared source library, Base and the first V
module. This test exercises kernel evaluation and a separate axiom audit.
It stops before W and Root.

    python3 -B rows/rebuild.py compile k5g0p0 --core bridge/src --out ROWS --build SAMPLE --sample 1

To check one complete row, choose an empty build location. To check the
whole set, generate all sources first and run the second command using
another fresh location.

    python3 -B rows/rebuild.py compile k5g0p0 --core bridge/src --out ROWS --build ONE --jobs 1
    python3 -B rows/rebuild.py compile all --core bridge/src --out ROWS --build ROWBUILD --jobs 1

Start with one worker. Increase `--jobs` only as available memory permits.
Rows run sequentially. V and W modules within a stage can run in parallel.
A full row takes many CPU hours, around a gigabyte or more of generated
sources and several additional gigabytes for compilation. Root imports
the full row graph. Allow several tens of gigabytes of RAM for this step.

The compiler sets the project search path to the row's own build
directory and recompiles the pinned library. The audit imports each
module in another Lean process and checks the named theorems using
`#print axioms`. The permitted standard axioms are `propext`,
`Classical.choice` and `Quot.sound`. A completed full row produces
`ROWBUILD/<key>/verified.json` with the target and Root digest. Each
`*Audit.log` records the printed axiom lists. Add `--resume` to reuse
your own interrupted build after validating the saved context, source,
dependency and object hashes. For independent verification start fresh
and avoid reusing third-party objects.

For the final policy bounds, follow the bridge README. Use `ROWS` as
its `--rows` argument. The bridge can compile all row sources directly,
or use a completed `ROWBUILD` as `--row-objects` in its staged build.
