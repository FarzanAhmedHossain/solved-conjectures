## Summary

Formalizes the computer-assisted proof of [Lyon's conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/a67b55e241c30676abb499c48224070ac9ff0ec5/results/lyon-gamma-median) on the gamma median. The status is **complete** (✅): no published theorem is assumed.

**Proved**

- A(a) = 2^(1/a) m(a) − a is strictly decreasing on (0, ∞).
- The facts of Berg and Pedersen on the median that are used, including convexity.
- The finite interval certificate, by kernel reduction and without `native_decide`.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/a67b55e241c30676abb499c48224070ac9ff0ec5/results/lyon-gamma-median/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.LyonGammaMedian` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
