## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/a027d371b2506b8dd1f5ba209f0b248d81dc8b1d/results/tournament-triangles-both-sides/PROOF.md) on [cyclic triangles on both sides of a vertex](https://github.com/1337isnot1337/solved-conjectures/tree/a027d371b2506b8dd1f5ba209f0b248d81dc8b1d/results/tournament-triangles-both-sides):

- every finite tournament of chromatic number at least four has a vertex with a cyclic triangle among its out-neighbours and another among its in-neighbours;
- four is best possible, by the eight-vertex example;
- Lemmas 1 to 3 and the properties used along the way.

The status is **complete** (✅) for the written results. The checker script, the computer runs on the review page and results quoted from other papers are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/a027d371b2506b8dd1f5ba209f0b248d81dc8b1d/results/tournament-triangles-both-sides/FORMALIZATION.md). No published theorem is assumed.

## Checks

- `lake build Conjectures.TournamentTrianglesBothSides` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.TournamentTrianglesBothSides` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search). No Lean proof of this theorem was found. [arXiv 2610.37920](https://arxiv.org/abs/2610.37920) has its own Lean code, for a different statement on complete pairs of cyclic triangles.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
