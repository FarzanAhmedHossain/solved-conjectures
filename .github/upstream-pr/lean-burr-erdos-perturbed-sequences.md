## Summary

Proves in Lean Theorems 1 and 2 of the [written proof](https://github.com/1337isnot1337/solved-conjectures/blob/a42d83cd660f920d2d4211086edb94842d9fee27/results/burr-erdos-perturbed-sequences/PROOF.md) for [Burr–Erdős's perturbation questions](https://github.com/1337isnot1337/solved-conjectures/tree/a42d83cd660f920d2d4211086edb94842d9fee27/results/burr-erdos-perturbed-sequences), with both examples:

- for ratios tending to the golden ratio φ and bounds ⌊β^n⌋ with 0 < β < φ, the obstruction to subcompleteness exists exactly when β ≤ 1;
- there is a subcomplete sequence of growth o(2^n) that no upward unit change makes complete.

The two goals of the [subcompleteness mission](https://github.com/1337isnot1337/solved-conjectures/blob/a42d83cd660f920d2d4211086edb94842d9fee27/integrations/prove2me/missions/burr-erdos-subcompleteness-threshold) follow directly. That was checked in a scratch file that is not committed, and the mission files are not changed.

The status is **complete** (✅). Some steps differ from the text (block length in Section 4, the hole count and a constant in Section 5); see [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/a42d83cd660f920d2d4211086edb94842d9fee27/results/burr-erdos-perturbed-sequences/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.BurrErdosPerturbedSequences` succeeds under the default lakefile (`-M4500`), with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BurrErdosPerturbedSequences` with the headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing and review pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the statements adversarially against every claim of the written pages. It found one side asymptotic not yet stated (`bigB_asymptotic`), which is added. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, open pull requests, the research branch, `lean/`, `integrations/` and public Lean code (a bounded search). The only Lean found was the mission goal files with proof placeholders.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
