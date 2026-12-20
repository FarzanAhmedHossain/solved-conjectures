## Summary

Partial Lean formalization of the [adjacency Nordhaus–Gaddum result](results/abreu-brondani-adjacency-nordhaus-gaddum/). The main conjecture is fully proved; only part of the converse of the equality case is missing.

**Proved, with no hypotheses ([PROOF.md](results/abreu-brondani-adjacency-nordhaus-gaddum/PROOF.md)):**
- `lambda2_add_lambda2_compl_le`: $`\lambda_2(G)+\lambda_2(\overline G)\le-1+\sqrt{n^2/2-n+1}`$ for every simple graph on $`n\ge2`$ vertices, where $`\lambda_2`$ is the second entry of Mathlib's sorted eigenvalue list `eigenvalues₀` of `adjMatrix`.
- `lambda2_add_lambda2_compl_le_sharp`: the sharper integer form of the bound.
- `seidel_spread_sq_le`, `seidel_spread_le` and `seidel_spread_attained`: the sharp Seidel spread bound and its attainment at every order.
- `pathBlowup_equality`: the balanced four-block path attains equality.
- `even_of_equality`: equality forces $`n`$ to be even.

The Courant–Fischer steps and spectral estimates are proved in the file; no linear-algebra fact is assumed.

**Not formalized:** the rest of the converse of the equality case, namely that equality forces $`4\mid n`$ and the four-block path structure, and the finite checks. See [FORMALIZATION.md](results/abreu-brondani-adjacency-nordhaus-gaddum/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The README emoji changes from ⬜ to 🟡, and the CONTENTS row, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`d1f6b6026`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
