# Timestamp proofs

[OpenTimestamps](https://opentimestamps.org) proofs for files that are not published here. Each proof commits to the SHA-256 digest of a file and anchors it in the Bitcoin blockchain, which shows that the file existed by the time of the attesting block. A proof reveals nothing about the content of the file, and the files themselves are kept offline.

| Proof | SHA-256 of the stamped file | Submitted |
|---|---|---|
| `2026-12-14_manuscript.zip.ots` | `d85c2c248634f86a242c04a66bb6152c88b76c9bc88b87d99f9f466cdc06ceb4` | 2026-12-14 |

To check a proof against a released file, drop both onto <https://opentimestamps.org>, or run `ots verify -f <file> <proof>`.
