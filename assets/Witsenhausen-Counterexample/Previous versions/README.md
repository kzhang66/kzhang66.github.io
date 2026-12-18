# Witsenhausen’s counterexample

[Research timeline](Timeline.md) · [Index of 393 results](Index.md) · [All file dates and hashes](File-records.csv) · [Verify the signatures](Verification.md)

## Dated research records

The [July 31 manuscript](Manuscripts/Early_006_witsenhausen_global_structure.pdf) studies global optimality through controlled-state laws. The [October 2 report](Continuations/Early_187_Witsenhausen_Round74_Report.pdf) studies contractive reconstruction and encoder rigidity. It is the earliest of [39 reports with verified OpenAI signatures](Verification.md#signed-research-reports). The signed creation dates run from October 2 through October 12, 2026.

| Original document | Creation time in UTC | Evidence |
|---|---|---|
| [Five-well numerical experiment](Research-notes/Early_003_wits_step3_results.json) | 2026-04-11 20:09:12.565787 | Library upload. The connection to the benchmark is inferred from the code and cost. |
| [Global variational certificates](Manuscripts/Early_006_witsenhausen_global_structure.pdf) | 2026-07-31 19:17:24.401346 | Library record. The PDF has no embedded signature. |
| [Round74 Report](Continuations/Early_187_Witsenhausen_Round74_Report.pdf) | 2026-10-02 23:25:14.508391 | Signed creation action in the PDF. |
| [Round94 Report](Continuations/Early_220_Witsenhausen_Round94_Report.pdf) | 2026-10-08 19:23:16.210899 | Signed creation action in the PDF. |
| [Checked Continuation 2026-10-12](Continuations/Early_240_Witsenhausen_Checked_Continuation_2026-10-12.pdf) | 2026-10-12 03:42:36.534373 | Signed creation action in the PDF. |

## What can be verified

The signed creation action is part of the PDF’s C2PA claim. The original PDF bytes, claim signature and OpenAI signing chain can be checked with [Verify.py](Verify.py). The timestamp token digest also matched. The validator could not establish trust in the separate timestamp authority. [Detailed results](Credentials.csv) list each check.

The Library dates are exported records. They are not signed by the PDF credentials. [Source records](Earlier-sources.csv) identify extracted files that inherit the parent archive’s dates. The [timeline](Timeline.md#file-dates-and-timestamp-receipts) includes separate OpenTimestamps receipts for two December manuscripts. GitHub records when these materials were published here. These dates do not establish authorship or first discovery.

[Current paper](../main.pdf) · [SHA-256 checksums](SHA256SUMS)
