## Summary

Formalizes the written solution of [Erdős's question on lemniscate area and transfinite diameter](https://github.com/1337isnot1337/solved-conjectures/tree/bf28cd39ded71b0f6eca1605a33af79e2cbd6252/results/erdos-continuum-lemniscate-area). The status is **complete** (✅): no published theorem is assumed.

**Proved**

- **Area estimate.** If all zeros of a monic polynomial lie in a connected set of capacity 1−c, then the area of |P| ≤ 1 is at least a constant times c². For zeros on a segment of that capacity the infimum is at most 16πc².
- **Inverse conformal maps.** For a normalized injective holomorphic function on the disk, the set where the derivative of the inverse exceeds L has area at most C/L⁴. The exponent 4 is sharp.
- **Zeros in a disk.** In degree n the smallest area for zeros in the disk, or on the circle, of radius 1−c has order 1/log(2+min(n, log(1/c))).

**Different from the text**

- The continuum is first enclosed in a polynomial lemniscate, and the exterior map of that lemniscate is used.
- Saddles are counted with a graph of descending paths instead of winding numbers, and Blaschke factors replace Jensen's formula.

The page also lists the remarks that are not formalized.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/bf28cd39ded71b0f6eca1605a33af79e2cbd6252/results/erdos-continuum-lemniscate-area/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosContinuumLemniscateArea` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
