## Summary

Proves in Lean the [written theorem](https://github.com/1337isnot1337/solved-conjectures/blob/e76f14696f02f6624abeee095a44643980e5dd9b/results/kvwx-colorability/EXACT.md) on [Kothari–Vempala–Wein–Xu's coloring conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/e76f14696f02f6624abeee095a44643980e5dd9b/results/kvwx-colorability): for every fixed ε > 0, all large n and every q ≥ n^(1/2+ε), there is a distribution on q-colorable graphs whose edge indicators on any set of at most κ log² n pairs are independent and fair. It follows that no multilinear polynomial of that degree weakly separates them from a uniform random graph.

The goal of the [mission](https://github.com/1337isnot1337/solved-conjectures/blob/e76f14696f02f6624abeee095a44643980e5dd9b/integrations/prove2me/missions/kvwx-colorability) is the same statement as `exact_moments`. The mission files are not changed.

The status is **complete** (✅). The sum of squares bound for the intermediate approximate distribution and the side remarks on the review pages are not formalized, and the step from a general polynomial to a multilinear one is not part of the Lean statement. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e76f14696f02f6624abeee095a44643980e5dd9b/results/kvwx-colorability/FORMALIZATION.md), which also lists where the Lean proof differs from the written one. No published theorem is assumed.

## Checks

- `lake build Conjectures.KVWXColorability` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.KVWXColorability` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions, quantifier order and main statements adversarially against the written pages. It did not read every module proof. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/` and public Lean code (a bounded search). The only Lean found for this result was the mission goal file with a proof placeholder.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
