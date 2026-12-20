## Summary

Complete Lean formalization of [Erdős–Pomerance distinct multiples](results/erdos-711-distinct-multiples/).

**Proved ([README](results/erdos-711-distinct-multiples/README.md)), with no hypotheses:**
- `main_bounds`: with $`L=\lceil P(12n)/(4n)\rceil`$, for all large $`n`$ we have $`H(n)\ll nL^2\log n`$ and $`f(n)\ll L^3\log n`$.
- `equivalence`: $`P(n)=n^{1+o(1)}`$, $`H(n)=n^{1+o(1)}`$ and $`f(n)=n^{o(1)}`$ are equivalent (`nearLinear_P_iff_nearLinear_H`, `nearLinear_H_iff_subpower_f`).

$`P`$, $`H`$ and $`f`$ are defined as in the source, through `HasDistinctMultiples` and `Guarantees`. The prime count in the fixed-ratio intervals is proved from Mathlib’s Chebyshev and Bertrand results, so no analytic number theory is assumed. The random rotation and scale are replaced by an explicit discretized averaging argument. Hall’s theorem and the CRT come from Mathlib.

**Not formalized:** nothing in the stated theorem. The finite arithmetic script remains a separate check. See [FORMALIZATION.md](results/erdos-711-distinct-multiples/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Complete. The entry is not in the ranked README table, so no emoji changes. The CONTENTS bullet, the landing page, REVIEW.md, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`3794f408c`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
