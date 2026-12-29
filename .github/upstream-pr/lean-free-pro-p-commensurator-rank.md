## Summary

Proves in Lean the written result on [commensurators of free pro-p groups of different ranks](https://github.com/1337isnot1337/solved-conjectures/tree/09d55e010b52f12305de7ba436a50623e1886168/results/free-pro-p-commensurator-rank). It answers Question 8 of Barnea, Ershov, Le Boudec, Reid, Vannacci and Weigel, *On commensurators of free groups and free pro-p groups*.

- **Theorem.** Let E be free pro-q of rank e ≥ 2 and F free pro-p of rank d ≥ 2. If their commensurators are isomorphic as abstract groups, then p = q, and the isomorphism is induced by an isomorphism between open subgroups. In particular it is a homeomorphism.
- **Corollary 1.** For p = q the commensurators are isomorphic exactly when (d − 1)/(e − 1) = p^s for an integer s.
- **Corollary 2.** Every abstract automorphism of such a commensurator is inner.
- Facts 1 to 5 and Lemmas 1 to 5 are proved.

The status is **complete** (✅). No published theorem is assumed. Lemma 3 uses the Baire category theorem in place of Willis's scale function. The definitions and the existence of free pro-p groups come from the Lean development for the [result on automorphisms of determinant 1](https://github.com/1337isnot1337/solved-conjectures/tree/09d55e010b52f12305de7ba436a50623e1886168/results/free-pro-p-perfect-automorphisms). See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/09d55e010b52f12305de7ba436a50623e1886168/results/free-pro-p-commensurator-rank/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.FreeProPCommensuratorRank` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
