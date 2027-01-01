## Summary

Formalizes the written disproof of the [Coffey–Smith conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/7e1f04a9254c5189c3c1c66e8cfa81cf0c0badc0/results/coffey-smith). The status is **complete** (✅): the final theorem has no hypotheses.

**Proved**

- Smith's three clauses cannot hold together, for any single ε with 0 < ε < 1/4.
- Under the Riemann hypothesis, the dyadic mean-square bound (1), the count (2) and its dyadic form (20), and the weighted series (19).
- The Riemann hypothesis holds if and only if the squares of the coefficients are summable (3). A polynomial bound on the coefficients implies it.

**Differences from the text**

- The Lean proof works inside the unit disk. It does not use the boundary function or the Riemann–von Mangoldt formula, so displays (4) to (16) and the identity (18) are not formalized as stated. FORMALIZATION.md lists them.

**Not claimed**

- The weaker upper-bound assertion of Coffey alone is not refuted.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/7e1f04a9254c5189c3c1c66e8cfa81cf0c0badc0/results/coffey-smith/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.CoffeySmith` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
