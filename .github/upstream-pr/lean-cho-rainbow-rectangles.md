## Summary

Proves in Lean the [written theorem](https://github.com/1337isnot1337/solved-conjectures/blob/907eb3b4c33bbf9798fd59897609fc6fd61e8f2c/results/cho-rainbow-rectangles/PROOF.md) on [rainbow rectangles](https://github.com/1337isnot1337/solved-conjectures/tree/907eb3b4c33bbf9798fd59897609fc6fd61e8f2c/results/cho-rainbow-rectangles):

- every proper edge-colouring of K_{m,2m} contains a rainbow K_{2,m}, in either orientation, exactly when m is 1, 2 or 3;
- for every m ≥ 4 a colouring with the minimum of 2m colours avoids both orientations;
- the general construction, the five-row array and its cycle structure.

The status is **complete** (✅) for the written theorem. The remarks on earlier constructions are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/907eb3b4c33bbf9798fd59897609fc6fd61e8f2c/results/cho-rainbow-rectangles/FORMALIZATION.md). No published theorem is assumed.

## Checks

- `lake build Conjectures.ChoRainbowRectangles` succeeds with narrow imports.
- The audited theorems depend only on the standard axioms `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ChoRainbowRectangles` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the verification guide, the dated receipts note and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages and arXiv:1412.3066. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search). No Lean proof of this result was found.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
