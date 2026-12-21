## Summary

Partial Lean formalization of [edge transport in Conway’s 99-graph problem](results/conway-99-transport/). It covers the unordered theorem of [PROOF.md](results/conway-99-transport/PROOF.md), the ordered theorem of [DIRECTED.md](results/conway-99-transport/DIRECTED.md) and the commuting-matrix consequence.

Each statement holds for any finite graph with Mathlib’s `G.IsSRGWith 99 14 1 2`, with no other hypothesis:
- `edge_transport`: there are 693 edges, and passing to the opposite side of a four-cycle connects them all.
- `dart_transport`: there are 1,386 ordered edges, and the parallel move across a four-cycle connects them all. In particular every edge can be carried to its reversal.
- `commuting_iff_mem_span`: a real matrix is supported on the edges and diagonal and commutes with the adjacency matrix $`A`$ exactly when it is in the span of $`I`$ and $`A`$. The matrix need not be symmetric.

Whether such a graph exists is still open, and nothing here decides it.

**Differences from the written proof:**
- Divisibility by seven comes from a nilpotent matrix over the field of seven elements.
- The exceptional three-level pattern is excluded by a quadratic sign relation instead of the rank-six Gram matrix.
- The skew-symmetric case uses a maximum principle instead of a sum of squares.

**Not formalized:** the square-vector spans in DIRECTED.md Section 4, including the cycle-space statement in the README; the transport of the fourteen neighbours; and the notes on covers, ranks, holonomy and binary incidence. The status is therefore Partial. See [FORMALIZATION.md](results/conway-99-transport/FORMALIZATION.md).

## Checks

- `lake build` of the modules succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with 6 new modules. I did not run the full project audit or the kernel replay locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is a partial-results bullet, not in the ranked README table, so no emoji changes. The CONTENTS bullet, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `a4830071c6`. The local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every PR head from #2700 through #2717 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
