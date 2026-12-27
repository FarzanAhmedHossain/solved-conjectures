## Summary

Proves in Lean the [written theorems](https://github.com/1337isnot1337/solved-conjectures/blob/300eadc0ee76e3a4f26a14af6e2e3e0b206c6602/results/achour-saturation/PROOF.md) on [Achour's saturation conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/300eadc0ee76e3a4f26a14af6e2e3e0b206c6602/results/achour-saturation):

- the conjecture is false, with a counterexample for every maximum degree at least three, including the 28-vertex graph;
- the excess over the conjectured bound is unbounded at each such degree;
- the bound holds for connected graphs of maximum degree at most two;
- the bounds on the best constant and the supporting lemmas.

The status is **complete** (✅) for the written theorems. `verify.py` is not ported and the 176-vertex first example on the review page is not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/300eadc0ee76e3a4f26a14af6e2e3e0b206c6602/results/achour-saturation/FORMALIZATION.md). No published theorem is assumed.

## Checks

- `lake build Conjectures.AchourSaturation` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.AchourSaturation` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages and the source statement of the conjecture. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search). No Lean proof of this result was found.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
