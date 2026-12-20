## Summary

Partial Lean formalization of the [Buys–van den Heuvel–Kang entry](results/buys-van-den-heuvel-kang-occupancy/). Its [pointwise theorem](results/buys-van-den-heuvel-kang-occupancy/POINTWISE.md), Conjecture 12 redux, is fully proved.

`conjecture12_redux`: let $`G`$ be a finite nonempty `SimpleGraph` with `CliqueFree 3`, of real average degree $`d`$, and let $`0\lt t\le1`$. Let $`W`$ be any function with $`W(u)\ge0`$ and $`W(u)e^{W(u)}=u`$ for $`u\ge0`$. Then:
- if $`d\ne2`$, $`\mathbb E_t\lvert I\rvert/\lvert V\rvert\ge(W(td)-W(2t))/(d-2)`$;
- if $`d=2`$, the bound is the continuous value $`te^{-W(2t)}/(1+W(2t))`$.

Here $`Z`$ and $`\mathbb E_t\lvert I\rvert`$ are sums over Mathlib’s independent sets. `conjecture12_redux_lambertW` instantiates $`W`$ with a Lambert function built from the intermediate value theorem. `expectedSize_eq_logDeriv` confirms that $`\mathbb E_t\lvert I\rvert=tZ'(t)/Z(t)`$.

The proof follows the written argument:
- the covariance identities;
- the star decomposition that uses triangle-freeness;
- Jensen, as a tangent-line bound for a concave function;
- the variance bound (`variance_bound`);
- the derivative identity $`t\alpha'=\mathrm{Var}/n`$;
- the differential inequality, split into a low range and a first-contact comparison.

Mathlib has no Lambert function, so its monotonicity, continuity and derivative are derived from the defining identity.

**Not formalized:** the elementary limit that gives the asymptotic Conjecture 12 at $`t=1`$, the separate free-energy proof in PROOF.md, and the Python finite checks. The README emoji therefore becomes 🟡, not ✅. See [FORMALIZATION.md](results/buys-van-den-heuvel-kang-occupancy/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The CONTENTS table cell becomes Partial with a scope link, the README emoji changes from ⬜ to 🟡, and the landing page gains a Lean status line. The verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`63769c628`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every open PR head through #2699 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
