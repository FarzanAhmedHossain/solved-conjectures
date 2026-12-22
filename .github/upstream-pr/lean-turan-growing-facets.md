## Summary

Lean formalization of the density theorem in [Turán density on one more vertex than the uniformity](results/turan-growing-facets/). The main theorem of [PROOF.md](results/turan-growing-facets/PROOF.md) is proved in the full range with no assumed theorem.

For $`3\le k\le r+1`$ and any $`r`$-uniform $`H`$ with $`k`$ edges on $`r+1`$ vertices:
- `turanDensity_facets_bounds`: $`(k/r)(1-100k^{-1/10})\le\pi(H)\le(k-1)/(r+1)`$.
- `turanDensity_facets_uniform`: for each $`\varepsilon\gt0`$ the lower bound $`(1-\varepsilon)k/r`$ holds once $`k\ge K(\varepsilon)`$, with $`K`$ independent of $`r`$.
- `turanDensity_facets_tendsto`: the ratio of $`\pi(H)`$ to $`k/r`$ tends to one along any sequence with $`k\to\infty`$, however slowly.

`turanDensity` is the limit of the extremal number divided by the binomial coefficient. `tendsto_turanDensity` proves that the limit exists.

**The cited theorem is not assumed.** For $`r\le k^2`$ the written proof cites Theorem 1.2 of [Pikhurko, Yang and Zhu](https://arxiv.org/abs/2610.11757v2). The Lean proof uses a direct colouring construction with an exponential moment bound instead. The range $`r\gt k^2`$ follows the written maximal-arc argument, with counting in place of probability.

**Limits**
- The lower bound says something only when $`k\gt100^{10}`$.
- The corollary on prime multiples (Erdős 538) is not formalized, so the status is Partial.

See [FORMALIZATION.md](results/turan-growing-facets/FORMALIZATION.md).

## Checks

- `lake build` of the new code succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The code is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The CONTENTS bullet links the Lean scope. The entry is not in the ranked README table, so no emoji changes. The result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `4ecd83cc04`. The local repository validators pass. `check_github_math.py` is left to CI.
- `docs/lean-status.md` is now about 200 bytes below its 200 KiB limit, so the status row is short and the details are in FORMALIZATION.md. This PR fits on current `main`, but the page will go over the limit once a few more rows land and will then need splitting.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every PR head from #2711 through #2721 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
