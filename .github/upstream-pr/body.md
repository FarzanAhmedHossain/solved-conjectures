## Summary

Partial Lean formalization of [strict growth for rectangular density](results/bulinski-rectangular-density/).

**Proved ([proof](results/bulinski-rectangular-density/PROOF.md)):**
- `finite_growth` and `infinite_growth`, assuming `TruncatedPlunnecke`: for $`0<r<k`$, $`q=r/k`$, $`0\in B`$ and $`0<\alpha=d_R(A)<\beta=d_R(kB)`$ with $`s=d_T(A)`$, we have $`d_R(A+rB)\ge\alpha+\frac{\beta-\alpha}{\beta-s}(s^{1-q}\beta^q-s)>\alpha`$. This holds for the finite box version and for the lower limit over growing rectangles.
- `finite_comparison` and `infinite_comparison`, with no hypotheses: $`d_R\le H(d_T)`$, where $`H(t)=1-(1-t)t^{t/(1-t)}`$.

**Hypothesis:** `TruncatedPlunnecke` is Bulinski's truncated Plünnecke inequality (his Theorem 2.1), stated for finite subsets of $`\mathbb Z^2`$. That is a special case of his abelian-group statement, so the theorems claim no more than the source gives.

**Not formalized:** the sharpness half of Theorem 2, the case $`\beta\le\alpha`$, the remark that $`0\in B`$ can be dropped in the infinite version, and the row estimates of ROWS.md. See [FORMALIZATION.md](results/bulinski-rectangular-density/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is a partial-results bullet, not in the ranked README table, so no emoji changes. The CONTENTS bullet, the landing page, REVIEW.md, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`00e9b321f`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, including #2673 and #2674. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
