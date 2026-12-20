## Summary

Partial Lean formalization of [Eriksson’s high-dimensional sparse-ruler conjecture](results/eriksson-high-dimensional-rulers/).

**Proved ([proof](results/eriksson-high-dimensional-rulers/PROOF.md)), with no hypotheses:**
- `card_sq_lower_bound`: if a finite $`A\subset\mathbb R^d`$ contains, as differences, every integer vector with all coordinates in $`[-N,N]`$, then $`\lvert A\rvert^2\ge(2N+1)^d/(1/2+e^{-d/7682400})`$. `card_sq_lower_bound_int` is the integer version.
- `triangle_bound`: the triangle-counting estimate behind it, proved by the phase obstruction, the character sum and the entropy-increment argument with the explicit constant.
- `F_upper`, `F_lower_normalised` and `F_lower_normalised_sharp`: the matching upper construction and the normalized lower bounds for $`F_d(N)`$.

**Assuming the limits exist:** `eriksson_conjecture_4_3_of_limits_exist` takes the hypothesis that $`c_d=\lim_N F_d(N)/N^{d/2}`$ exists for every $`d`$. It proves $`0\le\sqrt2-c_d/2^{d/2}\le\sqrt2e^{-d/7682400}`$ and $`c_d/2^{d/2}\to\sqrt2`$.

**Not formalized:** the existence of $`c_d`$ (Section 5 of the proof, which uses the prime number theorem) and the strict planar inequality $`c_2^2>4.88`$. See [FORMALIZATION.md](results/eriksson-high-dimensional-rulers/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The README emoji changes from ⬜ to 🟡. The CONTENTS row, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`3854b18a3`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head through #2684. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
