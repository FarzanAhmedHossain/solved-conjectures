## Summary

Formalizes the written result on [pairwise noncommuting elements of upper unitriangular groups](https://github.com/1337isnot1337/solved-conjectures/tree/9022de0fd09c551c800d37d5abac421de2705367/results/unitriangular-cliques). It answers two questions of Anil Kumar and Prajapati. Fix n ≥ 5, let ω_n(q) be the largest number of pairwise noncommuting elements of U_n(q), and put M = (n−1)(n−2)/2.

**Proved without hypotheses**

- ω_n(q)/q^M tends to 1.
- ω_n(q) = q^M + q^(M−1) − (n−3) q^(M−3) (q² + 1 − μ(q)) + O_n(q^(M−2)), where μ(q) is the largest size of a partial ovoid of W(3,q).
- The exact count for the matrices of the largest two nilpotency indices.
- No single polynomial gives ω_n(q) for all sufficiently large prime powers. This uses a deficiency bound q² + 1 − μ(q) ≥ q^(9/8)/32 for large odd q, which is proved here.

**Not proved**

The status is **partial** (🟡). The sharper inequality on odd orders, with exponent M − 7/4, is derived from the explicit hypothesis `DeficiencyTheorem`. This is the repository's [written theorem](https://github.com/1337isnot1337/solved-conjectures/blob/9022de0fd09c551c800d37d5abac421de2705367/results/tallini-partial-ovoids/global-gap.md) with exponent 5/4, which has no Lean proof. Without it the development proves the exponent M − 15/8.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/9022de0fd09c551c800d37d5abac421de2705367/results/unitriangular-cliques/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.UnitriangularCliques` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
