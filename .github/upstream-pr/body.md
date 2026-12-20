## Summary

Partial Lean formalization of the [Shiu harmonic-denominator result](results/shiu-harmonic-denominators/).

**Proved, from one explicit hypothesis ([PROOF.md](results/shiu-harmonic-denominators/PROOF.md)):**
- `harmonic_den_gap`: for every real $`A>1`$ there are arbitrarily large $`x`$ such that every integer $`n`$ in $`[x,Ax]`$ has $`\mathop{\mathrm{den}}(H_n)\lt\mathop{\mathrm{lcm}}(1,\ldots,n)`$. `gap_theorem` is the form used in the proof.
- `not_shiuConjecture` and `not_shiuConjectureEventually`: the two-sided estimate $`c\,x/\log x\lt G(x)\lt C\,x/\log x`$ fails, in both the all-$`x`$ and eventual forms.
- Supporting steps: `den_lt_lcmUpTo_of_witness` (the prime-witness lemma), `kronecker` (Kronecker's simultaneous approximation theorem, proved via Bohr's mean-value argument, not assumed), `fresh_of_emsalem` and `gap_of_kronecker_fresh`.

**Hypothesis:** `EmsalemHyperplaneBound`, a special case of Emsalem's theorem on hyperplanes and logarithms of primes as stated in Waldschmidt's notes (Chapter 13, page 13-2). The reviewer checked the statement against that source and found it neither vacuous nor stronger than the published theorem.

**Not formalized:** Emsalem's theorem itself, the finite check `check_example.py`, and the open question of whether $`G(x)`$ is unbounded.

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
