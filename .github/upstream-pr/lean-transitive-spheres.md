## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/dffc1d358f1471ea7a1af6858238800da16c640c/results/transitive-spheres/PROOF.md) on [Guo–Kang–Zwaneveld's vertex-transitive Seymour orientations](https://github.com/1337isnot1337/solved-conjectures/tree/dffc1d358f1471ea7a1af6858238800da16c640c/results/transitive-spheres):

- a finite vertex-transitive orientation has second out-spheres no larger than the first exactly when it is an iterated lexicographic product of the listed building blocks;
- the converse, and the consequence for Cayley orientations;
- the girth application and the example.

The status is **complete** (✅) for the written results. The unrestricted Caccetta–Häggkvist conjecture remains open. Hamidoune's second sphere bound is proved in the module for finite oriented graphs, so no published theorem is assumed. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/dffc1d358f1471ea7a1af6858238800da16c640c/results/transitive-spheres/FORMALIZATION.md).

## Checks

- `lake build Conjectures.TransitiveSpheres` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.TransitiveSpheres` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. It did not compare against the source paper itself. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/` and public Lean code (a bounded search). No Lean proof of this result turned up.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
