## Summary

Proves in Lean the written result on [entire functions bounded on a set and bounded away from zero off it](https://github.com/1337isnot1337/solved-conjectures/tree/31c7d2fbe66335d1e3a984388d46b69a184e49c7/results/rubel-bounded-entire). It answers a question of Rubel, Problem 2.54 in the collection of Hayman and Lingham.

Let E be a closed set in the plane. Suppose that one transcendental entire function is bounded on E and that another is bounded away from 0 off E. The question asks whether a single transcendental entire function does both.

- The answer is no.
- The set in the example is explicit: a closed sector around the negative half-line, together with very small discs around the points 4ⁿ.
- Every entire function that is bounded on this set and bounded away from 0 off it is constant.

The status is **complete** (✅). No published theorem is assumed. Harnack's inequality on discs is proved from Mathlib's Poisson formula. The closing remarks of the written proof are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/31c7d2fbe66335d1e3a984388d46b69a184e49c7/results/rubel-bounded-entire/FORMALIZATION.md).

## Difference from the written proof

The two separate functions are exp(−z²) and cosh √z instead of infinite products. Harnack's inequality and a maximum principle replace Jensen's formula and the Poisson representation in a half-plane.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.RubelBoundedEntire` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
