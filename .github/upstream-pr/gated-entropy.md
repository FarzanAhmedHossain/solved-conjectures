Lean proof of part of `results/fei-gated-phase-extensions/PROOF.md`, a result of this repository on the Friedgut–Kalai Fourier entropy–influence conjecture.

**Checked in `Conjectures.GatedEntropyInfluence`**

- Both inequalities of the gated extension lemma.
- Closure under the influence budget, with the constant of the written proof.
- The edge-isoperimetric inequality used in it.
- The entropy–influence bound for an exclusive-or of monomials in which each one reuses at most `R` earlier variables and has more fresh variables than reused ones.

**Statement match**

The written proof bounds the Fourier rank of the selector by the dimension of a frequency subspace. The Lean statement takes a set of translations that leaves the selector unchanged, of size at least `2^(n-d)`. It also assumes the selector takes the value `-1` somewhere. [FORMALIZATION.md](https://github.com/FarzanAhmedHossain/solved-conjectures/blob/claude/lean-gated-entropy/results/fei-gated-phase-extensions/FORMALIZATION.md) lists what is outside the proof: the shared private gates, the linear hypergraph case, closure from a nonconstant start, the incidence theorem and the conjecture itself. The Lean status is **partial**.

**Checks run locally**

- The module builds with no warnings.
- `scripts/verify_lean_target.py` passes (strict source, every owned declaration, stock-kernel replay).
- `check_readme_verification.py`, `check_lean_docs.py` and the site build pass.

No independent review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
