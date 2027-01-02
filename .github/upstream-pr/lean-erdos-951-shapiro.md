## Summary

Partial formalization (🟡) of the [results on Shapiro's separated generators (Erdős 951)](https://github.com/1337isnot1337/solved-conjectures/tree/46eb43f9b5f8969228ce0c1001472eb916900dcc/results/erdos-951-shapiro). **The two main theorems of the page are not proved here.** Lean derives the uniform theorem from three claims of its written proof, and these claims are explicit hypotheses:

- `FixedFieldBounds`: the limiting bounds for each fixed field other than Q(√5).
- `GoldenFieldBounds`: the asymptotic counts in Q(√5).
- `FinitenessAssertion`: for each ε, only finitely many fields matter above a common cutoff.

They are not published theorems. Their written proofs use the prime ideal theorem, Mitsui's prime element theorem, lattice point counts and a sieve in number fields.

**Proved without these hypotheses**

- `signed_products_separated`: in the signed golden-ratio construction, products over different exponent vectors are at least one apart.
- `schinzel_unit`: Schinzel's height inequality for units of totally real fields.
- `pos_mulIndependent_separated`: with positive conjugates in the box, independence implies separation.
- `quadratic_regulator_bound` and `quadratic_field_proportions`: the regulator bound for real quadratic fields other than Q(√5), and the proportions 0.675 and 0.588 that follow.
- `selberg_upper_bound`: the algebra of the Selberg sieve over ideals.
- All numerical enclosures that `check_uniform.py` checks for the constants.

**Proved from the hypotheses**

- `uniform_extremum_of_ingredients`: both extremal asymptotics, the bounds for separated families and the unique maximality of Q(√5).
- `small_of_large_degree` and `small_of_large_discr`.

`higher_degree_proportions` has the regulator bound for degree at least three as its own hypothesis.

**Not covered**

- Proofs of the three hypotheses.
- The main theorem of `SIGNED.md`, one infinite sequence with the stated density. It is not stated in Lean.
- The question of Erdős 951 for arbitrary reals, which stays open.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/46eb43f9b5f8969228ce0c1001472eb916900dcc/results/erdos-951-shapiro/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.Erdos951Shapiro` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
