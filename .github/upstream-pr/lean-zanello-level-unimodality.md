## Summary

Proves in Lean the written results on [unimodal level Hilbert functions](https://github.com/1337isnot1337/solved-conjectures/tree/82269534f80372d509a5844cd9affcab8f624713/results/zanello-level-unimodality). They answer Zanello's Question 6, which asks for the largest type that forces unimodality in codimension three. The answer is four.

- Over every field, a level algebra of codimension at most three and type at most four has a unimodal Hilbert function. In codimension at most two this holds for every type.
- Over every infinite field there are non-unimodal examples in codimension three for every type from five on, in codimension four for every type from two on, and in every codimension from five on for every type.
- The explicit examples of the written proof are included with their entries.

The status is **complete** (✅). No published theorem is assumed. The special case of Green's restriction theorem that the proof needs is proved. The module uses ZanelloLevelInterval. Gorenstein algebras of codimension four are not treated, as in the written proof. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/82269534f80372d509a5844cd9affcab8f624713/results/zanello-level-unimodality/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ZanelloLevelUnimodality` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
