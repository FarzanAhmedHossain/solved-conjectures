## Summary

Formalizes the written disproof of the [Chaudhary–Khmiri–Mazhouda conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/435e798b5bfeb0aaec3cd36d029e51ca5f84549a/results/chaudhary-khmiri-mazhouda) on the Li coefficients of automorphic L-functions. The status is **complete** (✅): no published theorem is assumed.

**Proved**

- For the quadratic character modulo 3 twisted by the idele norm to the power 8i, all Li coefficients exist as limits over zeros, and Re λ(2) − Re λ(1) < −3/2.
- This twist is a continuous unitary character of the idele class group of the rationals, with conductor 3 and the stated Euler factors and archimedean parameter. Its completed L-function is entire.
- So the conjecture fails for GL₁, even if it only asks for weak monotonicity. It also fails in the analytic class used by the source.
- The decimal interval bounds of the written proof, by ball arithmetic that the kernel evaluates.
- The Riemann hypothesis for the quadratic L-function is equivalent to the one for its twist. Neither is proved or assumed.

**Differences from the text**

- The Hadamard product is replaced by limits over zeros in growing disks, proved with the Borel–Carathéodory inequality.
- The remainder bounds (17) and (18) belong to the Python program. The Lean arithmetic has its own error bounds.

**Not covered**

- Automorphic representations of GL_N for N ≥ 2 are not defined. The conjecture covers all N, so the case N = 1 refutes it, but that last step is in words.
- Positivity of the Li coefficients without monotonicity is not decided, as in the written proof.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/435e798b5bfeb0aaec3cd36d029e51ca5f84549a/results/chaudhary-khmiri-mazhouda/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ChaudharyKhmiriMazhouda` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
