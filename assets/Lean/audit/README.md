# Paper and Lean statements side by side

The [reproduction](../reproduction/) shows that the archive compiles. This folder addresses a different question: do the Lean theorems say what the paper says? The two tables below compare them by reading.

| Table | What it compares |
| --- | --- |
| [Appendix statements](appendix-statements.md) | 29 numbered statements of Appendices A to E, each with the Lean theorem that states it, its hypotheses and its constants |
| [Inline results](inline-results.md) | The 385 `Inline` modules, in groups, with the sentences of the paper that they formalize. Supporting modules are marked as such |

The numbered statements of Sections 2 to 6 are indexed in [results.tsv](../results.tsv) and described in the [overview](../README.md). A [third table](../appendix/COVERAGE.tsv) goes in the other direction. It lists sentences, numbers and tables of the paper, most of them in Section 6 and Appendix E, with the theorems that prove them.

The comparisons were done by Claude, an AI model made by Anthropic, at the author's request, against `main.tex` of 2026-12-18 and the modules of the clean build. Every Lean declaration named in the tables can be checked with `#check` and `#print axioms` after importing its module. The inline table abbreviates the names, as explained there.
