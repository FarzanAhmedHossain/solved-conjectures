## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/a0fd190434b45482fbbdd16b6643058a991450c9/results/gilboa-hefetz-degree/PROOF.md) on the [Gilboa–Hefetz comparison for rainbow bicliques](https://github.com/1337isnot1337/solved-conjectures/tree/a0fd190434b45482fbbdd16b6643058a991450c9/results/gilboa-hefetz-degree):

- every proper edge-colouring of the complete graph on 3t−2 vertices contains a rainbow K_{2,t}, for t ≥ 3;
- when t−1 is a positive power of three, the degree threshold is at most 3t−3 while the balanced bipartite threshold is 3t−2, so the comparison is strict for infinitely many t;
- the first example, K_{2,4}.

The status is **complete** (✅) for the written results. The exact degree threshold is left open, as in the source, and `check.py` is not reproduced. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/a0fd190434b45482fbbdd16b6643058a991450c9/results/gilboa-hefetz-degree/FORMALIZATION.md), which also records two shorter steps in the Lean proof. No published theorem is assumed.

## Checks

- `lake build Conjectures.GilboaHefetzDegree` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.GilboaHefetzDegree` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide, the dated receipts note and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages and arXiv:1507.07381. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search). No Lean proof of this result was found.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
