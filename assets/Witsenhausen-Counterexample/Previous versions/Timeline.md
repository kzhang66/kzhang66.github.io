# Research timeline

The classical problem has a Gaussian initial state with standard deviation 5, unit observation noise variance and a weight of 0.04 on the squared first action. The table gives the lower endpoint for the unrestricted problem as reported in each document. In particular, the narrow interval for a local minimum in C94 does not give the same precision for the global minimum.

[All previous versions](Index.md) · [File records](File-records.csv) · [SHA-256 checksums](SHA256SUMS) · [Current paper](../main.pdf)

## Earlier work

Dates below use the last saved time in New York. The April files were uploaded. The July manuscript is the earliest dedicated generated manuscript located in this collection. See [independent checks](Verification.md) for the distinction between recorded dates and signed dates.

| Saved in New York | Source | Result or scope |
|---|---|---|
| 2026-04-11 | [Numerical experiment](Research-notes/Early_003_wits_step3_results.json) | The uploaded five-well calculation records a cost of 0.16692231226648602. Its relation to the benchmark is inferred from the code and values. |
| 2026-07-31 | [Research memorandum](Manuscripts/Early_006_witsenhausen_global_structure.pdf) | The manuscript studies global variational certificates, the exact affine phase and dual potentials. It leaves the canonical nonlinear optimizer open. |
| 2026-08-03 | [Finite-source bound](Manuscripts/Early_028_certified_integrated_m4_pair_lower_bound_witsenhausen.pdf) | The analysis develops an integrated pair bound for four source points. |
| 2026-09-13 | [Reconstruction](Research-notes/Early_124_Witsenhausen_All_Band_Reconstruction_and_Global_Search_2026-09-14.md) | The note studies reconstruction across bands and the remaining global search. |
| 2026-10-02 | [Round 74](Continuations/Early_187_Witsenhausen_Round74_Report.pdf) | The earliest signed PDF in this collection studies contractive reconstruction and encoder rigidity under geometric conditions. |
| 2026-11-02 | [November checkpoint](Continuations/Early_260_Witsenhausen_Round92_20261102_Technical_Checkpoint.txt) | The checkpoint explicitly records that both global goals remained unresolved. |
| 2026-11-14 | [Continuation 25](Continuations/Early_267_Witsenhausen_Continuation25_20261114_Technical_Checkpoint.md) | This technical checkpoint precedes the C27 series below. |
| 2026-11-20 | [Lower-bound note](Research-notes/Early_269_LOWER_BOUND_CERTIFICATE_0_163200397.md) | The note reports a lower bound beginning 0.163200397. The later C27 entry reports a weaker number. These records have separate histories and require independent mathematical review. |

## Global bounds from C27 onward

| Saved in New York, 2026 | Source | Reported global lower endpoint | Development |
|---|---|---:|---|
| Nov 24 | [C27](Continuations/C027.txt), notes and [C28](Continuations/C028.pdf), p. 1 | 0.163196167383… | C27 records the existing bounds and studies a path between two candidate designs. C28 improves the feasible upper bound. |
| Nov 25 | [C33](Continuations/C033.pdf), p. 1 | 0.163315036821818761 | Theorem 1 gives lower bounds on the heights of jumps of every optimal signal. |
| Dec 5 | [C86](Continuations/C086.pdf), p. 1 | 0.163411702766064613 | The calculation compares a finite source with the Gaussian source and distinguishes accuracy in cost from accuracy in the two actions. |
| Dec 10 | [C92](Continuations/C092.pdf), p. 1 | 0.163412426036923402 | A score identity sharpens the lower bound. |
| Dec 12 | [C94](Continuations/C094.pdf), p. 1 and [C95](Continuations/C095.pdf), p. 5 | 0.163412426036923402 | C94 establishes local optimality on the full line. C95 studies stability under finitely many measurements. The global lower bound is unchanged. |
| Dec 12, 2:59 p.m. | [C96](Continuations/C096.pdf), p. 1 | 0.16509266917 | Theorem 1 uses ordered minima of the estimation risk to locate central jumps of every optimal signal. |
| Dec 12–13 | [C98](Continuations/C098.pdf) and [C99](Continuations/C099.pdf), p. 1 | 0.16576594174 | C98 restricts the central branches. C99 gives a sequence converging to one global optimum in both actions. Whether it recovers the C94 pair remains open in C99. |
| Dec 13, 12:54 p.m. | [C100](Continuations/C100.pdf), p. 1 | 0.16692231009554064768250026 | Theorem 1 places every unrestricted optimum in the class studied in C94. This connects the local analysis to a global lower bound. |
| Dec 13, 2:00 p.m. | [C101](Continuations/C101.pdf), p. 1 | 0.166922310095540647682618158 | Theorem 1 tightens the interval further and gives a selection rule and an implementation. |

Later on December 13, [Note 103](Research-notes/Universal103.pdf) treated finite signal resolution and bounded gain. The 123-page manuscript [Constructing Globally Optimal Control Laws for Witsenhausen’s Counterexample](Research-notes/Global_Control_Laws.pdf) states the construction in Theorem 3.1 (p. 8), the result on tail jumps in Theorem 4.4 (p. 17) and the leading cost under a gain constraint in Theorem 5.3 (p. 19).

## File dates and timestamp receipts

The dates above refer to the last modification recorded by ChatGPT Library, converted to America/New_York and displayed to the minute. The [file records](File-records.csv) preserve both creation and modification times in UTC. For example, the 123-page manuscript has a creation time of 22:30:56 UTC on December 13 and a last modification time of 23:28:58 UTC that day. The earlier time refers to the file entry, which may have changed since its creation. The PDF creation fields are embedded metadata.

These records describe saved copies. They do not independently establish first discovery, public release or mathematical correctness. The checksum list identifies the published files. The file records also give the original digests for C69 and C72, whose private project links have been removed. No OpenTimestamps proof is claimed for December 13.

Two archived PDFs match the SHA-256 digests in the following public OpenTimestamps receipts.

| Document | Original receipt | Git commit on Dec 14, 2026 (UTC) | Upgraded receipt |
|---|---|---|---|
| [v2](Manuscripts/Structure_and_Construction_v2.pdf) | [PDF receipt](../../timestamps/2026-12-14_manuscript.pdf.ots) | [07:21:26](https://github.com/kzhang66/kzhang66.github.io/commit/17f4d4a18da2026b10ada6cfd31c42e1c610619f) | [v2 receipt](../../timestamps/2026-12-14_manuscript_upgraded.pdf.ots) |
| [v3](Manuscripts/Structure_and_Construction_v3.pdf) | [PDF receipt](../../timestamps/2026-12-14_manuscript_v3.pdf.ots) | [15:45:10](https://github.com/kzhang66/kzhang66.github.io/commit/ae6d88f621ffeded9715b1b2a2183e7c77611942) | [v3 receipt](../../timestamps/2026-12-14_manuscript_v3_upgraded.pdf.ots) |

The times in this table are Git commit times. Checking the document digest and verifying the time attestation are separate operations. From this directory in a checkout of the repository, run the following commands to check the archive and verify the upgraded receipts with the OpenTimestamps client.

    sha256sum -c SHA256SUMS
    ots verify -f Manuscripts/Structure_and_Construction_v2.pdf ../../timestamps/2026-12-14_manuscript_upgraded.pdf.ots
    ots verify -f Manuscripts/Structure_and_Construction_v3.pdf ../../timestamps/2026-12-14_manuscript_v3_upgraded.pdf.ots
