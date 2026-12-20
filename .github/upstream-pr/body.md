## Summary

Partial Lean formalization of [Kotrbčík et al.’s double-torus coloring question](results/grunbaum-even-double-torus/).

**Proved ([README](results/grunbaum-even-double-torus/README.md)), with no hypotheses:**
- `exists_even_double_torus_triangulation_without_grunbaum_coloring`: some oriented map is a triangulation with all vertex degrees even, has Euler characteristic $`-2`$, is loopless, has a nonseparating digon and has no Grünbaum coloring.
- For the explicit map `T` on 54 darts: `T_counts` (7 vertices, 27 edges, 18 faces), `T_eulerChar`, `T_isEven` (degrees 10, 8, 10, 8, 6, 6, 6), `T_loopless`, `T_triangle_corners_distinct`, `T_hasNonseparatingDigon` and `T_no_grunbaum_coloring`.

Maps are rotation systems: a vertex rotation, a fixed-point-free edge involution and a connectivity field, with faces given by their composite. Counts are numbers of cycles. Representativity at least two is defined as looplessness, as the docstring says. Non-colorability reduces to a proper 3-edge-coloring of the cubic dual, which a small kernel search (`decide +kernel`, 2476 nodes) refutes.

**Not formalized:** minimality of 18 triangles, uniqueness, the other surfaces in the table, and the topological reading of the combinatorial conditions: the classification of surfaces, looplessness giving representativity at least two, and essentiality of nonseparating curves. See [FORMALIZATION.md](results/grunbaum-even-double-torus/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The README emoji changes from ⬜ to 🟡. The CONTENTS row, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`00e9b321f`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, including #2673 and #2674. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
