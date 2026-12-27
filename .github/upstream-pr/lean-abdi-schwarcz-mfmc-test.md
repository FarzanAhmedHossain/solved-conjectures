## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/890114e73dcb8a057aea692598c22b1e81cc89a8/results/abdi-schwarcz-mfmc-test/PROOF.md) behind the [Abdi–Schwarcz test for ideal clutters](https://github.com/1337isnot1337/solved-conjectures/tree/890114e73dcb8a057aea692598c22b1e81cc89a8/results/abdi-schwarcz-mfmc-test):

- the half rank bound on the least failing weights;
- the resulting finite test for the max-flow min-cut property;
- the lemma on integer sums and its sharpness;
- a concrete ideal clutter that fails the property, on which the bound is attained.

The status is **complete** (✅) for the written results. This is a partial result on an open problem: the question whether the cover value can always be taken to be two, and the replication conjecture, remain open. The bounds quoted from the source paper are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/890114e73dcb8a057aea692598c22b1e81cc89a8/results/abdi-schwarcz-mfmc-test/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.AbdiSchwarczMfmcTest` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.AbdiSchwarczMfmcTest` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the landing page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/` and public Lean code (a bounded search). No Lean proof of this result turned up.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
