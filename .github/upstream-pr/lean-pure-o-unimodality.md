## Summary

Formalizes the written proofs on [unimodal pure O-sequences](https://github.com/1337isnot1337/solved-conjectures/tree/19651e3e2e554e5c8c2e65e20ad3afd396c5ea0d/results/pure-o-unimodality), Problems 3 and 4 of Migliore, Nagel and Zanello. The status is **partial** (🟡): three entries of the table rest on explicit hypotheses.

**Proved with no assumption**

- Problem 4: a nonunimodal pure O-sequence of socle degree four exists exactly in codimension at least 13.
- The table of Problem 3 for r ≤ 2 and r ≥ 6.
- All the nonunimodal examples, including those for r = 3, 4, 5.

**Proved under explicit hypotheses**

- The entries for r = 3, 4, 5. The hypotheses are the five-variable search, Chuang's computation for four variables, Boyle's theorem for three variables and alinamuliak's two computations.

**Not covered**

- The search program for five variables is not formalized.
- Hibi's inequalities are not proved in general; only the case needed is proved.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/19651e3e2e554e5c8c2e65e20ad3afd396c5ea0d/results/pure-o-unimodality/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PureOUnimodality` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
