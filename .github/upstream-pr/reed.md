This formalizes part of the repository's own partial result on [Reed's bound under substitution](https://github.com/1337isnot1337/solved-conjectures/blob/1798c982da65543f6bfbe8c68955f17749a0364e/results/reed-chromatic-substitution-surplus/PROOF.md). Reed's conjecture remains open.

[`ReedSubstitution.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/1798c982da65543f6bfbe8c68955f17749a0364e/lean/Conjectures/ReedSubstitution.lean) proves:

- the colour reduction: substituting `H i` needs as many colours as substituting cliques of order `χ(H i)`;
- `2χ ≤ n + ω`, and the formulas for `Δ(Q[H])` and `ω(Q[H])`;
- the uniform replacement theorem: if `ω(Q) ≤ Δ(Q)`, in particular if `Q` is connected and not complete, and the clique blow-up of `Q` by `χ(H)` satisfies Reed's bound, then so does `Q[H]`.

This is the earlier substitution argument, not the theorem on sufficiently large substitutions in `modules.md`, which remains unformalized along with the claw-free corollary (it needs King and Reed's theorem), the complete joins, local comparison and cutoff. The status is partial. See the [scope](https://github.com/1337isnot1337/solved-conjectures/blob/1798c982da65543f6bfbe8c68955f17749a0364e/results/reed-chromatic-substitution-surplus/FORMALIZATION.md).

Checks run locally: `scripts/verify_lean_target.py` on eight theorems (strict source, standard axioms only, stock-kernel replay), `check_readme_verification.py` and `check_lean_docs.py`. The full `scripts/verify_lean.sh` and hosted math rendering were not run locally. No independent review. No ranked README row changes.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
