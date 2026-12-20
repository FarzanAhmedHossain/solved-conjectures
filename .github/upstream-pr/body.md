## Summary

Partial Lean formalization of the [Berge–Fulkerson entry](results/berge-fulkerson/). Its main sufficient criterion is fully proved.

**Proved ([proof](results/berge-fulkerson/PROOF.md)), with no hypotheses:**
- `berge_fulkerson_of_switch_forest`: let `ends : E → Sym2 V` be a loopless cubic multigraph, and let `P : Fin 4 → Finset (E × Fin 2)` be pairwise disjoint perfect matchings of its doubled graph. Take switches whose residual copies and matching copies are pairwise disjoint, with an acyclic incidence graph in which every connected component contains an even number of odd residual cycles. Then the graph has a Berge–Fulkerson cover: six perfect matchings covering every edge exactly twice.
- `berge_fulkerson_of_switch_forest_simpleGraph`: the same for a cubic `SimpleGraph`.
- `Switch.circuit_simple`: the switch circuits are simple, so the definition need not assume it.

Doubled edges are `E × Fin 2`, so the copies stay distinct. Residual cycles are the components of the residual 2-factor, and the incidence graph is a Mathlib `SimpleGraph` with `IsAcyclic`. The proof follows the written splicing induction. Each switch merges distinct current cycles, the final components are the unions over incidence components, and an even 2-regular multigraph splits into two perfect matchings.

**Not formalized:** the minimum-cost T-join certificate, the colour-repair parity system, the companion notes, and the NP-completeness of extending two prescribed matchings. The unrestricted conjecture is not claimed. See [FORMALIZATION.md](results/berge-fulkerson/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is a partial-results bullet, not in the ranked README table, so no emoji changes. The CONTENTS bullet, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`0f68c6610`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every open PR head through #2689 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
