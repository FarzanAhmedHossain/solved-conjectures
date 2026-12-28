## Summary

Proves in Lean most of the written results on [generic initial ideals of submaximal minors](https://github.com/1337isnot1337/solved-conjectures/tree/5e4a43519541bb8ba7cbab0d5bc25df48df6f423/results/submaximal-minors-gin), including the answer to Question 2 of Hongmiao Yu.

Proved without assumptions, for a field of characteristic zero, n ≥ 3 and the ideal I of the (n−1)-minors of the generic n × n matrix:

- For every diagonal order, in(I) and I have the same generic initial ideal for the degree reverse lexicographic order. Its generators are given explicitly.
- The quotients by in(I) and by I have the strong Lefschetz property.
- The image of in(I) in a polynomial ring in four variables is computed, which is Lemma 3 of the written proof.

The status is **partial** (🟡). Corollary 2 lists all sizes for which the two Lefschetz properties hold for minors that are not maximal. In Lean it takes Yu's results for the other sizes as one explicit hypothesis, `YuResults`. The remark on maximal minors of matrices that are not square uses the same hypothesis.

The Gröbner basis of the minors, the Cohen–Macaulay property, the lemma of Wiebe and Murai and the theorem of Bayer and Stillman, which the written proof cites, are not assumed. A direct count of independent monomials replaces them. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/5e4a43519541bb8ba7cbab0d5bc25df48df6f423/results/submaximal-minors-gin/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.SubmaximalMinorsGin` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
