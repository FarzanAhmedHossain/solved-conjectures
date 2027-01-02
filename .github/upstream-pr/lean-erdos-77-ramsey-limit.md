## Summary

Formalizes the written proofs on [Ramsey growth, balanced colourings and stability](https://github.com/1337isnot1337/solved-conjectures/tree/93b732b044e8af5cb22a1098c54d5b026c7b4f05/results/erdos-77-ramsey-limit). The status is **complete** (✅) for the theorems of that page, which are a partial result. **The existence questions of Erdős 77 and 627 stay open.** No published theorem is assumed.

**Proved**

- `area_identity` and `series_test`: the gap between the Ramsey thresholds q(k) and r(k) equals the integrated gap between the two covering statistics, up to an error at most C/X.
- `comparison_tfae`: q(k)/r(k) is subexponential if and only if the two statistics agree outside a set of logarithmic density zero, and if and only if there are nearly optimal balanced colourings along a sequence of orders with asymptotically equal consecutive logarithms.
- `existence_equivalence`: in that case the two limits exist together, and one is the square of the base-two logarithm of the other.
- `interval_obstruction`: otherwise whole intervals [N, N^(1+c)] have no balanced near-optimal graph.
- The weighted statistics, with evenness, convexity, the growth bound and the one-sided derivatives at zero.
- `deletion_stability`, `diagonal_tfae`, `simultaneous` and `exponents_agree_iff`: the structure of sequences that attain the upper exponents after deletion of o(n) vertices.

The product endpoint identities of Henriksson, which the page credits, are proved as well.

**Not covered**

- The existence of the limit of R(k, k)^(1/k).
- Some intermediate displays as separate statements, the source audit and the finite script.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/93b732b044e8af5cb22a1098c54d5b026c7b4f05/results/erdos-77-ramsey-limit/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.Erdos77RamseyLimit` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
