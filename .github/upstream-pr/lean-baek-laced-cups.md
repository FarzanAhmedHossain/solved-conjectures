## Summary

Proves in Lean the [written result](https://github.com/1337isnot1337/solved-conjectures/blob/1435e0426809f176bd00b5e826223d9a2d46c5f5/results/baek-laced-cups/PROOF.md) on [Baek's interweaving conjecture for laced cups](https://github.com/1337isnot1337/solved-conjectures/tree/1435e0426809f176bd00b5e826223d9a2d46c5f5/results/baek-laced-cups): for every n ≥ 3 and k ≥ 1, an ordered triple coloring on at least C(n−1, 2) + k vertices with no four-vertex cap and no n-cup has k laced cups on n−1 vertices whose endpoints weakly interweave.

The goal of the [mission](https://github.com/1337isnot1337/solved-conjectures/blob/1435e0426809f176bd00b5e826223d9a2d46c5f5/integrations/prove2me/missions/baek-laced-cups) follows directly. That was checked in a scratch file that is not committed, and the mission files are not changed.

The status is **complete** (✅). The literature comparison is not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1435e0426809f176bd00b5e826223d9a2d46c5f5/results/baek-laced-cups/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.BaekLacedCups` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BaekLacedCups` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages and the arXiv text of Definitions 4.4 and 4.5. It added a construction showing that the hypotheses hold for every n. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/` and public Lean code (a bounded search). The only Lean found for this statement was the mission goal files with a proof placeholder. The review page records that another public formalization proves only boundary cases.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
