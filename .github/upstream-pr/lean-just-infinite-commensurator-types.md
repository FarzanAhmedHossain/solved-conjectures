## Summary

Proves in Lean the written result on [commensurators of just infinite groups](https://github.com/1337isnot1337/solved-conjectures/tree/b434bfe59dbfa4a2d01c3cbd584fe0970e5ca545/results/just-infinite-commensurator-types). It answers Questions 4, 5 and 6 of Barnea, Ershov and Weigel, *Abstract commensurators of profinite groups*.

- **Question 4.** There is a hereditarily just infinite profinite group of mysterious type. The version that Reid noted as open, with a locally compact envelope, is included.
- **Question 5.** There is a hereditarily just infinite profinite group of simple type with no injective continuous homomorphism to GL_n(K), for any n and any nonarchimedean local field K. So it is not of Lie type.
- **Question 6.** A group of simple type can have a topologically simple envelope whose image in the commensurator is smaller than the intersection of all open normal subgroups. The example has two topologically simple envelopes, one a proper open subgroup of the other.

The status is **complete** (✅). No published theorem is assumed. Propositions 5.1 and 5.5 and Theorem 5.4 of the source, which the written proof uses, are proved too.

**Scope.** Algebraic groups are not defined in Lean. The step from "of Lie type" to "compact subgroup of a linear group over a local field" is explained on the page. The variants for pro-p groups and for compactly generated envelopes stay open, as in the written proof. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/b434bfe59dbfa4a2d01c3cbd584fe0970e5ca545/results/just-infinite-commensurator-types/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.JustInfiniteCommensuratorTypes` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
