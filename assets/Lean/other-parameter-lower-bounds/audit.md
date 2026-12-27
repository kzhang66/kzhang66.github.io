# Verification record

Kaiqing Zhang · AI-assisted · Based on *A Constructive Solution to Witsenhausen’s Counterexample*

Lean 4.19.0 (6caaee842e94) and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b were used on x86-64 Linux. Each of the four final declarations has no hypotheses. A separate Lean process imported each final module. Compilation and the final imports exited with code 0. All four axiom reports list exactly `propext`, `Classical.choice` and `Quot.sound`.

| k | Declaration | Signature and axiom output |
|---|---|---|
| 0.1 | `ContactsV3.Hats.Check.strict_k1` | [Import audit](InspectK1.out) |
| 0.3 | `ContactsV3.lower3` | [Import audit](Inspect.out) |
| 0.4 | `ContactsV3.lower4` | [Import audit](Inspect.out) |
| 0.5 | `ContactsV3.lower5` | [Import audit](Inspect.out) |

## Scope

For k = 0.1, the duplicate compilation matched the object hashes for all 12,804 project modules. The import audit covered 16,694 modules including dependencies. The exact decimal was also checked against the theorem's rational expression in Lean.

For the other three coefficients, Lean checked 91,445 finite proof modules covering 1,299,923 pages in 24 tables. Each table root was independently reimported. The release generator reproduced every finite module's source hash. The 172 supporting bridge modules were rebuilt separately. Three site modules then grouped the root theorems by coefficient. The final module applied the comparison theorem to those three groups. Its clean import resolved 111,367 modules including the dependencies. The [module inventory](modules.tsv.gz) records the SHA-256 digests of the imported objects in both graphs and of sources where available. A dash means the source was not recorded beside that import.

The build reused the classical theorem and its dependencies at k = 0.2. It did not recompile the whole earlier paper. Published historical object hashes can differ across builds. The source replay uses the pinned v14 manifests. Witnesses, source hashes and build logs are reproducibility aids. The mathematical evidence is in the Lean proof terms.

## Reproducing the large imports

Two attempts to import the combined graph using the default memory mappings ended with a segmentation fault on a host with a 65,530 mapping limit. The successful run used the file-reading option in the [instructions](README.md#large-imports-on-linux). It reused the three individually checked site modules after verifying their hashes. A fresh process then imported the combined module and printed the declarations, axioms and definitions. No Lean executable, proof term, goal or system-wide setting was changed. The log excerpts omit machine-specific module paths.

This record describes the author's verification. Independent review by the leaderboard maintainers is separate.
