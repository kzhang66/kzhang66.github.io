# Paper and Lean statements side by side

The [reproduction](../reproduction/) shows that the archive compiles. This folder addresses a different question: do the Lean theorems say what the paper says? The two tables below compare them by reading.

| Table | What it compares |
| --- | --- |
| [Appendix statements](appendix-statements.md) | 29 numbered statements of Appendices A to E, each with the Lean theorem that states it, its hypotheses and its constants |
| [Inline results](inline-results.md) | The 385 `Inline` modules, each with the sentence of the paper that it formalizes |

The numbered statements of Sections 2 to 6 are indexed in [results.tsv](../results.tsv) and described in the [overview](../README.md).

The comparisons were done by Claude, an AI model made by Anthropic, at the author's request, on 2026-12-19, against `main.tex` of 2026-12-18 and the modules of the clean build. They are not a third-party review and are not themselves machine-checked. Every Lean declaration named in the tables can be checked with `#check` and `#print axioms` after importing its module.
