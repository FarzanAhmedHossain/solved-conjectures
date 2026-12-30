## Summary

Formalizes part of the written proofs on the [Erdős–Purdy–Straus triangle area ratio](https://github.com/1337isnot1337/solved-conjectures/tree/4416c5474437bcca27037b05c24b4f4e104c0803/results/erdos-purdy-straus-areas). The status is **partial** (🟡): the theorems for general n ≥ 7 are not proved.

**Proved**

- The sharp ratio and the equality cases for n = 6.
- For every n ≥ 6, that the ratio ⌊(n−1)/2⌋ is attained by all three listed families.
- The classification when some line holds at least ⌊(n−1)/2⌋+1 points.
- Blaschke's inscribed triangle bound, and several local estimates.

**Conditional**

- Both general theorems, from one explicit proposition `OddGeneralPosition`. It is the main case analysis of the written proofs, not a published theorem.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/4416c5474437bcca27037b05c24b4f4e104c0803/results/erdos-purdy-straus-areas/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosPurdyStrausAreas` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
