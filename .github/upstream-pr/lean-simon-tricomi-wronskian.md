## Summary

Full Lean formalization of [Simon’s Tricomi determinant conjecture](results/simon-tricomi-wronskian/), as proved in [PROOF.md](results/simon-tricomi-wronskian/PROOF.md), with no assumed hypotheses.

`simon_tricomi_conjecture` covers every $`n\ge1`$ and all real $`b,d\gt0`$ above Simon’s staircase. For every $`z\gt0`$ the determinant $`D^n_{b,d}(z)`$ is differentiable and positive with negative derivative, so it is strictly decreasing on the positive half-line. If $`d\le n`$, its logarithmic derivative is below $`-b/z`$.

**Definitions**
- `tricomiPsi` is $`\Psi`$, defined by its Laplace integral for a positive first parameter. `tricomiPsi_integrable` proves convergence.
- `simonDet` is the determinant of the matrix with entries $`(d-n+j)_i\,\Psi(b,b+1-d+n-i-j,z)`$.
- `AboveStaircase` transcribes the staircase relation from [Simon’s paper](https://arxiv.org/abs/1207.6464). `aboveStaircase_iff` proves it equivalent to $`\lfloor b\rfloor+\lfloor d\rfloor\ge n-1`$.

**Also proved:** the derivative identity for every real $`d`$, the limit at infinity, and the ratio statements in the README.

**Difference from the written proof:** the derivative identity comes from an algebraic identity for Hankel matrices of an arbitrary sequence, so no analytic continuation is needed.

The signs of higher derivatives are not claimed. The differential equation of $`\Psi`$ is not formalized. See [FORMALIZATION.md](results/simon-tricomi-wronskian/FORMALIZATION.md).

## Checks

- `lake build` of the new code succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The code is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Complete. The README emoji changes from ⬜ to ✅, and the CONTENTS row is updated. The result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `4ecd83cc04`. The local repository validators pass. `check_github_math.py` is left to CI.
- `docs/lean-status.md` is now about 200 bytes below its 200 KiB limit, so the status row is short and the details are in FORMALIZATION.md. This PR fits on current `main`, but the page will go over the limit once a few more rows land and will then need splitting.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every PR head from #2711 through #2721 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
