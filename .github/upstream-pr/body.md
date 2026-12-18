## Summary

Partial Lean formalization of [Eriksson’s quantum Schrijver and Bethe conjectures](results/quantum-schrijver/), README rank 105. Its README emoji changes from ⬜ to 🟡.

- **Unconditional.** `QuantumSchrijver.problem83_counterexample` and `problem83_unbounded` prove that the proposed upper estimate $`D(A)\le2^{n/2}\exp M(A)`$ fails, and fails by an unbounded factor, for two positive definite $`2\times2`$ matrices. $`D`$ is the literal coefficient of $`z_1\cdots z_n`$ in $`\det(\sum z_iA_i)`$. $`M`$ is defined from the source's Bethe free energy. The arithmetic is exact: $`D=67073/262144`$ against the bound $`1/8`$.
- **Conditional on a published theorem.** `quantum_schrijver_bounds_of_AOG` proves both lower inequalities (7) and (8) for every order $`n`$ and every $`A\in\mathcal Q_n`$. It takes the Anari–Oveis Gharan polynomial pairing theorem ([arXiv:1702.02937](https://arxiv.org/abs/1702.02937)) as the explicit hypothesis `AOGPairing`, which is not formalized. The hypothesis requires nonnegative coefficients, real stability and $`\alpha\in[0,1]^E`$, so it is implied by the published theorem.
- **Not formalized:** the counterexample in orders $`n\ge3`$ and with trace-one normalization, the order-three $`7/4`$ supplement, and the cyclic principal-minor construction.

## Checks

- `lake build Conjectures.QuantumSchrijver` succeeds. The file compiles with `-DwarningAsError=true`.
- The axioms are `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, landing page, verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
