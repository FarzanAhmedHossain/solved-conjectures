## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/0c30787a45f614c068889e65a8e0194cbfc9b70f/results/nguyen-splitting/PROOF.md) on [Nguyen's splitting question for induced paths](https://github.com/1337isnot1337/solved-conjectures/tree/0c30787a45f614c068889e65a8e0194cbfc9b70f/results/nguyen-splitting):

- arbitrarily large graphs with no large pure pair and no splittable induced subgraph;
- the failure of the four-vertex path alternative with the original blockade bounds;
- the rooted classification and the semidense alternative;
- Nguyen's Lemma 3.5, which the written page cites, so no published theorem is assumed.

The goal of the [mission](https://github.com/1337isnot1337/solved-conjectures/blob/0c30787a45f614c068889e65a8e0194cbfc9b70f/integrations/prove2me/missions/nguyen-splitting) follows. That was checked in a scratch file that is not committed, and the mission files are not changed.

The status is **complete** (✅). The count of exactly five rooted types is not stated as a theorem. The random permutations of the written proof are replaced by random maps. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/0c30787a45f614c068889e65a8e0194cbfc9b70f/results/nguyen-splitting/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.NguyenSplitting` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.NguyenSplitting` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages and the source paper's question. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/` and public Lean code (a bounded search). The only Lean found for this target was the mission goal files with a proof placeholder.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
