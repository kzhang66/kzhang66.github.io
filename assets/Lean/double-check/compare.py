"""Compare the published v14 replay tables. This script does not invoke Lean."""
import csv
from collections import Counter
from pathlib import Path

here = Path(__file__).resolve().parent


def read(path):
    with path.open(encoding="utf-8", newline="") as fp:
        return list(csv.DictReader(fp, delimiter="\t"))


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


def index(rows):
    result = {row["module"]: row for row in rows}
    require(len(result) == len(rows), "duplicate module")
    return result


old = index(read(here / "results.tsv") + read(here / "further.tsv"))
new = index(read(here / "replay-2026-12-29.tsv"))
extra = {"V14AllOptimalPairs", "RdEDebit"}
require(len(old) == 30600 and not (extra & old.keys()), "archive inventory")
require(new.keys() == old.keys() | extra, "module sets differ")
require(all(r["status"] == "OK" for r in new.values()), "unsuccessful replay")
require(Counter(r["stage"] for r in new.values()) ==
        {"checkpoint": 3441, "continuation": 27161}, "stage counts")
fields = {"object_sha256": "object_sha256", "constants": "checked",
          "theorems": "theorems", "skipped": "unsafe_partial"}
for name, row in old.items():
    require(row["status"] == "OK" and row["axioms"] == "0", name)
    for first, second in fields.items():
        require(row[first] == new[name][second], name + " " + first)
require(sum(int(new[n]["theorems"]) for n in old) == 3936553, "theorem total")
coverage = read(here / "coverage-2026-12-29.tsv")
require(len(coverage) == len({r["result"] for r in coverage}) == 58, "result count")
for row in coverage:
    require(int(row["project_closure"]) == int(row["replayed"]) > 0, row["result"])
    require(set(row["entry_modules"].split(",")) <= new.keys(), row["result"])
print("Matched all 30,600 archive modules. Both separate files recorded OK.")
print("All 58 result rows report complete project coverage.")
