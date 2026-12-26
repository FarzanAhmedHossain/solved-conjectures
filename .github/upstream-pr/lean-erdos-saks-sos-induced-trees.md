## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/1c5edec64d9121fcede39593142b171c23e11ce6/results/erdos-saks-sos-induced-trees/PROOF.md) on the [Erdős–Saks–Sós induced tree question](https://github.com/1337isnot1337/solved-conjectures/tree/1c5edec64d9121fcede39593142b171c23e11ce6/results/erdos-saks-sos-induced-trees):

- the limit of f(n, rho) divided by log log n, equal to 2 + 2/c;
- the two-sided estimate with its error terms;
- the radius lemma that the lower bound uses.

The upper construction differs from the written one; [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1c5edec64d9121fcede39593142b171c23e11ce6/results/erdos-saks-sos-induced-trees/FORMALIZATION.md) says how. The goal of the [mission](https://github.com/1337isnot1337/solved-conjectures/blob/1c5edec64d9121fcede39593142b171c23e11ce6/integrations/prove2me/missions/erdos-saks-sos-induced-tree-excess) follows. That was checked in a scratch file that is not committed, and the mission files are not changed.

The status is **complete** (✅).

## Checks

- `lake build Conjectures.ErdosSaksSosInducedTrees` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosSaksSosInducedTrees` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the statements adversarially against the written pages. This is not independent human review.

The Lean gate ran one upstream commit earlier. `main` was then merged in; it added a separate module, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/` and public Lean code (a bounded search). The only Lean found was the mission goal files with a proof placeholder.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
