## Summary

Partial Lean formalization of the [Rota flag-block transfer entry](results/rota-flag-block-tilings/). The [prescribed-block criterion and the flag transfer](results/rota-flag-block-tilings/PROOF.md) are fully proved.

Rows `α` and columns `β` are finite types of size $`n`$, and the graph is a relation `adj : α → β → Prop`. A factor assigns each column a row-block label so that the column blocks have size $`s`$ and are completely joined to the row block with the same label.

- `exists_prescribed_factor` and `not_exists_prescribed_factor` give `prescribed_factor_threshold_iff`. If every vertex misses at most $`K`$ opposite vertices and $`n\gt0`$, every prescribed row partition extends to such a factor exactly when $`n\ge2sK`$. Sharpness is proved for every prescribed partition. The written proof omits the hypothesis $`n\gt0`$: for $`n=0`$ the empty factor exists. FORMALIZATION.md records this.
- `prescribed_factor_budgets_iff`: with separate row and column budgets, the sharp criterion is $`\min(K_L,m)+\min(K_R,m)\le m`$, where $`m=n/s`$.
- `flag_grid_schedule` and `flag_transfer`: given $`n`$ bases presented layer by layer along a chain of sets, and the ordering condition on the increments, the full Rota transversal decomposition exists. The square Rota statement for each nonunit quotient layer is an explicit hypothesis, which the written proof also names as its input. Unit layers are handled by Hall’s theorem.

The proofs use the capacitated Hall argument (`Finset.all_card_le_biUnion_card_iff_exists_injective`) and the written Hall-failing construction.

**Not formalized:** the weaker block-instance version of the layer hypothesis, deriving layered bases from adapted bases of flats, and the other notes: the irregular-block, multiplicity, repair and two-row completion notes. See [FORMALIZATION.md](results/rota-flag-block-tilings/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is a partial-results bullet, not in the ranked README table, so no emoji changes. The CONTENTS bullet, the landing page, the Rota section of `docs/lean-status.md`, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`0f68c6610`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every open PR head through #2694 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
