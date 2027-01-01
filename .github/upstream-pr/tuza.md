This formalizes part of the repository's own partial result on [Tuza's conjecture when no triangle has two high-multiplicity edges](https://github.com/1337isnot1337/solved-conjectures/blob/a1288b476fdc4c85d35ab1c1e752e2d1f1eca42f/results/tuza-single-spine-triangles/PROOF.md). It is **conditional**: the written weighted matching lemma is a hypothesis, not proved. Tuza's conjecture remains open.

[`TuzaSpine.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/a1288b476fdc4c85d35ab1c1e752e2d1f1eca42f/lean/Conjectures/TuzaSpine.lean) proves, assuming that lemma:

- if each triangle has at most one edge in at least three triangles, there are edge-disjoint triangles `P` and a triangle cover `C` with `|C| ≤ 2|P|`;
- the same for families of triples, with the slack term of the written estimate;

and, without the lemma, that the conflict graph of ordinary triangles has no triangle component.

Not formalized: the weighted lemma (it uses Tutte–Berge, Mantel and Brooks) and the examples. The status is partial. See the [scope](https://github.com/1337isnot1337/solved-conjectures/blob/a1288b476fdc4c85d35ab1c1e752e2d1f1eca42f/results/tuza-single-spine-triangles/FORMALIZATION.md).

Checks run locally: `scripts/verify_lean_target.py` on three theorems (strict source, standard axioms only, stock-kernel replay), `check_readme_verification.py` and `check_lean_docs.py`. The full `scripts/verify_lean.sh` and hosted math rendering were not run locally. No independent review. No ranked README row changes.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
