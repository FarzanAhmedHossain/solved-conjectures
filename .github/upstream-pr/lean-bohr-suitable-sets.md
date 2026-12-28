## Summary

Proves in Lean the written results on [suitable sets in Bohr topologies and in small groups](https://github.com/1337isnot1337/solved-conjectures/tree/0e777a612a13e14c807270ae7e16c364f11cd7d5/results/bohr-suitable-sets). They answer Problems 5.3 and 1.2 in the 1997 survey of Tkachenko.

A subset S of a topological group is suitable if it is discrete, S together with the neutral element is closed, and S generates a dense subgroup. The Bohr topology of a group is the weakest topology for which all continuous homomorphisms to compact groups are continuous.

- There is a discrete group of cardinality ℵ₁ whose Bohr topology is Hausdorff and has no suitable set. So the answer to Problem 5.3 is no, in ZFC.
- Every Hausdorff topological group with fewer than 𝔠 elements has a suitable set if and only if the continuum hypothesis holds. This settles Problem 1.2.
- For a zero-dimensional compact space K and a finite perfect group F, the topology of pointwise convergence on the group of continuous functions from K to F is the Bohr topology of the discrete group.

The status is **complete** (✅). No published theorem is assumed. Mathlib has no Peter–Weyl theorem, so the part that is needed is proved. The theorem that countable Hausdorff groups have suitable sets, which the text cites, is proved too. The remarks in Section 4 are not formalized. The module imports `EGHShelahGraphAvoidance`, which is already on `main`, for the type ω₁. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/0e777a612a13e14c807270ae7e16c364f11cd7d5/results/bohr-suitable-sets/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BohrSuitableSets` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
