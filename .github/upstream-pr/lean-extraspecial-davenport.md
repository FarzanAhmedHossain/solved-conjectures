## Summary

Partial Lean formalization of the [disproof of Volkmann’s small Davenport formula](results/extraspecial-davenport/), following [PROOF.md](results/extraspecial-davenport/PROOF.md). Volkmann independently disproved the formula, later at rank 31; the attribution is kept.

$`E_s`$ is the extraspecial group of order $`3^{2s+1}`$ and exponent three, defined as a concrete group with its order, exponent, centre and commutator subgroup proved. $`d(G)`$ is the largest length of a list with no nonempty selection that multiplies to the identity in some order. Lean proves that the maximum exists for finite groups.
- `exists_productOneFree_3357`: such a list of 3,357 elements exists in $`E_2\times C_3^{1673}`$.
- `volkmann_formula_false`: the formula $`d(E_2\times C_3^r)=2r+10`$ does not hold for all $`r`$. `volkmann_formula_fails_of_ge` shows it fails for every $`r\ge1673`$.
- `smallDavenport_lower_bound`: $`d(E_s\times C_3^r)\ge4s+2r+3`$ for $`s\ge2`$ and $`s+r\ge1675`$.
- `smallDavenport_eq_of_volkmann_upper_bound`: equality, with Volkmann’s published upper bound as an explicit hypothesis.

**Certificate:** the kernel checks the 3,738 nonempty Boolean solutions through `decide`, with no compiler axioms. 116 of the 1,646 equations are rewritten using earlier equations, so the radical coordinates of the list can differ from the output of `check.py`. FORMALIZATION.md explains this.

**Not formalized:** Volkmann’s upper bound, the [realization theorem](results/extraspecial-davenport/REALIZATION.md) and the rank-31 lists. See [FORMALIZATION.md](results/extraspecial-davenport/FORMALIZATION.md).

## Checks

- `lake build` of the new code succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The code is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The README emoji changes from ⬜ to 🟡, and the CONTENTS row is updated. The result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `4ecd83cc04`. The local repository validators pass. `check_github_math.py` is left to CI.
- `docs/lean-status.md` has 555 bytes left under its 200 KiB limit on `main`, and this row takes 310 to 360. This PR fits on current `main`, but only one of my open PRs can merge before that page needs splitting.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, the `research` branch, PR #2580 and every PR head from #2708 through #2727. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
