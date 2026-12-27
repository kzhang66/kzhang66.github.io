# Proof downloads

The [release](https://github.com/kzhang66/kzhang66.github.io/releases/tag/lean-other-parameters-v1) holds the Lean sources for k = 0.1 and 24 compressed integer witnesses for the other three settings. Run `python3 parts/fetch.py` from the parent directory to download them here and verify their SHA-256 hashes. Use `--offline` to check a local copy or `--only k1` and `--only upper` for a partial download.

The integer witnesses guide the generation of Lean proof terms. To check the bounds, run the Lean build and audit described in the parent directory.
