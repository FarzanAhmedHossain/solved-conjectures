## Summary

Proves in Lean the written results on [homogeneous approximation without symmetry](https://github.com/1337isnot1337/solved-conjectures/tree/e6f714d500002493f6be2fc4fd727410ec33fbfc/results/kroo-nonsymmetric-bodies). They answer Problems 7, 8 and 9 in Kroó's survey of 2023.

The boundary of a convex body has the homogeneous approximation property if every continuous function on it is a uniform limit of sums of two homogeneous polynomials of degrees n and n + 1. The survey asks what happens when the body is not symmetric about the origin.

- The boundary of a ball of radius 1 has the property exactly when it does not contain the origin. The same holds for ellipsoids.
- A convex polytope with the origin in its interior that is not symmetric never has the property. Even the constant 1 is not a limit.
- If a convex body around the origin has the property, then its boundary is smooth near each boundary point v for which −v is outside the body.

The status is **complete** (✅). No published theorem is assumed. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e6f714d500002493f6be2fc4fd727410ec33fbfc/results/kroo-nonsymmetric-bodies/FORMALIZATION.md).

## Reuse

The modules import `KrooLAlphaSpheres.Basic`, `KrooNonconvexPolytopes.Basic` and `CyrusianKaplanPolyhedronVertices`, which are on `main`.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.KrooNonsymmetricBodies` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
