## Summary

Formalizes the written disproof of [Zanello's Gorenstein Interval Conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/84689fee4bf13b4d0b9ee0c78876502e3bc7a60c/results/zanello-gorenstein-interval), Conjecture 1.1(ii). The status is **complete** (✅): no published theorem is assumed.

**Proved**

- For every d ≥ 14 and m ≥ 1 there are Gorenstein Hilbert functions of socle degree d with a gap of m missing values at one symmetric pair of entries, over every field.
- The transfer theorem between level vectors and Gorenstein Hilbert functions, including the case of socle degree 14.
- The initial drop lemma and the formula for the coefficient ring.

**Different from the text**

- The initial drop lemma is proved by a different argument, without Green's theorem or general linear forms.

**Scope**

- The contraction observation needs characteristic zero. The first socle degree in which the conjecture fails is not determined.

The proof builds on the existing Gorenstein and level Hilbert function modules.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/84689fee4bf13b4d0b9ee0c78876502e3bc7a60c/results/zanello-gorenstein-interval/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ZanelloGorensteinInterval` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
