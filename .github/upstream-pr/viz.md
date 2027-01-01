This formalizes part of the repository's own partial result on [representative-cross projections for Vizing's conjecture](https://github.com/1337isnot1337/solved-conjectures/blob/3f7009c82dbf849e1a2110a05a7e22846f9ab2d9/results/vizing-representative-projections/PROOF.md). Vizing's conjecture remains open.

[`VizingProjections.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/3f7009c82dbf849e1a2110a05a7e22846f9ab2d9/lean/Conjectures/VizingProjections.lean) proves:

- the representative-cross lemma: for any choice of fibre representatives, the projected cross of a dominating set of `G' □ H'` dominates `G □ H`;
- if the fibres have at least `s` and `t` vertices, then `γ(G □ H) · s t ≤ (s + t − 1) · γ(G' □ H')`;
- the exact bound for fibre sizes at least 2 and 3 when the quotients preserve `γ`, **assuming** the two-thirds inequality of Aliabadi and Krop as a hypothesis.

The one-sided saturation theorem of the same result is already formalized by Clear1nsight in [`Saturation.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/research/research/vizing-conjecture/Saturation.lean) on `research`, so it is not repeated here. The other refinements are not formalized. The status is partial. See the [scope](https://github.com/1337isnot1337/solved-conjectures/blob/3f7009c82dbf849e1a2110a05a7e22846f9ab2d9/results/vizing-representative-projections/FORMALIZATION.md).

Checks run locally: `scripts/verify_lean_target.py` on three theorems (strict source, standard axioms only, stock-kernel replay), `check_readme_verification.py` and `check_lean_docs.py`. The full `scripts/verify_lean.sh` and hosted math rendering were not run locally. No independent review. No ranked README row changes.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
