## Summary

Partial formalization (🟡) of the [unit-circle bounds on algebraic curves](https://github.com/1337isnot1337/solved-conjectures/tree/067aeae029b57caec44a4b6d1d487ec9adaee8dc/results/erdos-104-unit-circles), which are partial results on Erdős problem 104. **Every theorem of the two written proofs is derived in Lean from three published theorems that are explicit hypotheses:**

- `RazSharirDeZeeuw`: Theorem 1.1 of Raz, Sharir and de Zeeuw (arXiv:1504.05012).
- `SolymosiZahl`: Theorems 1.3 and 1.4 of Solymosi and Zahl (arXiv:2211.13294).
- `SharirZahl`: Theorem 1.3 with Definition 3.1 of Sharir and Zahl (arXiv:1604.07877).

**Proved from these hypotheses**, for the number U(P) of unit circles through at least three of n points

- All points on a curve of degree at most D: U(P) ≤ K·D^(39/2)·n^(11/6) with an absolute constant, and U(P) ≤ K·n^(12/7) with a constant that depends on D.
- Points covered by m ≤ n curves of bounded degree: U(P) ≤ K·m^(9/7)·n^(12/7), also with points outside the cover, and the little-oh consequence.
- Two of the three points on prescribed curves and an arbitrary third point: at most K·n^(15/8+ε) circles for every ε > 0, also in the dual form with unit circles centered at the sites.

The first bound needs only the first hypothesis. The next group needs the first two, and the two-site bounds need all three.

**Proved without hypotheses**

- The trace lemma `exists_multiplicity` of the two-site proof.
- The counted sets of circles are finite.

**Not covered**

- Proofs of the three published theorems.
- The unrestricted subquadratic bound for problem 104, which others have proved in Lean. The page credits them.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/067aeae029b57caec44a4b6d1d487ec9adaee8dc/results/erdos-104-unit-circles/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.Erdos104UnitCircles` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
