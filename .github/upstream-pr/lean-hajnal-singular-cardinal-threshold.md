## Summary

Partial formalization of [Hajnal's singular ordinal threshold](https://github.com/1337isnot1337/solved-conjectures/tree/f5af5dd738287bf45a4789c3508ec2cbce55bcc3/results/hajnal-singular-cardinal-threshold):

- Theorem 1: at a singular cardinal μ with 2^μ = μ⁺ there is an almost disjoint family whose members are contained in every set of order type μ·cf(μ), and every smaller order type fails in ZFC;
- the affirmative answer to Problem 37(A) under GCH;
- Theorem 2, the case of countable cofinality.

The status is **partial** (🟡): Theorem 3, the independence of the cardinal statement at ℵ_ω by forcing, is not formalized, and neither is the second deduction in Section 6. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/f5af5dd738287bf45a4789c3508ec2cbce55bcc3/results/hajnal-singular-cardinal-threshold/FORMALIZATION.md).

The statement of `sharp_ordinal_threshold` closes the goal of the [mission](https://github.com/1337isnot1337/solved-conjectures/blob/f5af5dd738287bf45a4789c3508ec2cbce55bcc3/integrations/prove2me/missions/hajnal-singular-cardinal-threshold), checked in a scratch file that is not committed. The mission files are not changed.

## Checks

- `lake build Conjectures.HajnalSingularCardinalThreshold` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.HajnalSingularCardinalThreshold` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. It did not open the 1971 source. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/` and public Lean code (a bounded search). The only Lean found for this result was the mission goal and definitions.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
