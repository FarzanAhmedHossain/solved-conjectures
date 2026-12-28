## Summary

Proves in Lean the written results on [the cycle index of generalised wreath products](https://github.com/1337isnot1337/solved-conjectures/tree/5124f37ef099d944dad00dc2ae6acda64880d2a7/results/wreath-cycle-index). They answer the main problem in Section 5 of *Product action* by Cameron, Gewurz and Merola.

A generalised wreath product combines permutation groups along a finite partially ordered set I. The problem asks for the number of its orbits on n-tuples, or better for its cycle index.

- The number of orbits on n-tuples is a sum over the order-preserving maps from I to the partitions of an n-element set. This holds for all factors, also infinite ones, as an equation of cardinals.
- A similar sum counts the orbits that a permutation of the positions fixes. These numbers are the coefficients of the modified cycle index, up to known factors.
- So the cycle indices of the factors and I determine the cycle index of the product, for finite groups and for oligomorphic groups.
- The two known cases and a formula for the Parker vector follow. Parker's lemma is proved.

The status is **complete** (✅). No published theorem is assumed. One remark on how the result relates to earlier work is not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/5124f37ef099d944dad00dc2ae6acda64880d2a7/results/wreath-cycle-index/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.WreathCycleIndex` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
