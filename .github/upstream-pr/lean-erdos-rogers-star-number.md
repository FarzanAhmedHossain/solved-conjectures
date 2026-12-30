## Summary

Formalizes the written proofs on the [Erdős–Rogers star number](https://github.com/1337isnot1337/solved-conjectures/tree/e84f7142336618ee90a9f95934c5e64ca68cd7e7/results/erdos-rogers-star-number). The status is **partial** (🟡), because the theorem on translates of a general convex body rests on two published theorems that are explicit hypotheses.

The star number counts how many members of a covering meet one member, itself included. Erdős and Rogers conjectured the lower bound 2ⁿ⁺¹ − 1.

**Proved without assumptions**

- For every n ≥ 6 some periodic tiling of ℝⁿ by convex polytopes has star number at most 124·2ⁿ⁻⁶ − 1. So the conjectured bound fails in every dimension from six on.
- For every n ≥ 64 there are such tilings by centrally symmetric polytopes, and in dimension 8r + t the saving is exponential in r. The elementary example on the integer grid is also covered.
- For n ≥ 64 the unit cube has arbitrarily fine finite covers by closed convex sets below the corresponding bound.
- For tilings by translates of a zonotope, in every dimension, every tile meets at least 2ᵈ⁺¹ − 1 tiles. The bound on contacts of codimension one, the cases of equality and the multiplicity theorem for integer dilations are included. The brick tiling attains the bound.

**Proved from the hypotheses**

- The same bounds for translates of any convex body in dimensions one through five.

**Assumed**

- `MinkowskiVenkovMcMullen`: a convex body whose translates tile space is a centrally symmetric polytope with centrally symmetric facets, and has a face-to-face lattice tiling.
- `GarberVoronoiFive`, for dimension five only: such a tile in ℝ⁵ is affinely equivalent to the Voronoi cell of a lattice.

**Not covered**

- Two side remarks: the shell sizes of the E₈ lattice, and that two cells of the grid construction are not translates.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e84f7142336618ee90a9f95934c5e64ca68cd7e7/results/erdos-rogers-star-number/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosRogersStarNumber` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
