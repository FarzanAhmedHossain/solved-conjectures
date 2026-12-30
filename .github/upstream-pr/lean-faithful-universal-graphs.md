## Summary

Formalizes the written proof on [faithful universal graphs without a complete minor](https://github.com/1337isnot1337/solved-conjectures/tree/e12946d0f7ad6bc671c54ec8733d41dc9b6c67dc/results/faithful-universal-graphs), Problem 6.3 of Bastide, Esperet, Groenland, Hilaire, Rambaud and Wesolek. The status is **complete** (✅): no published theorem is assumed.

**Proved**

- For every t ≥ 4 and all large n, a graph without a K_t minor that contains every such graph with n vertices has at least 2^(ctn) vertices, with an absolute constant c > 0. The bound holds even if only graphs of pathwidth less than 2t have to be contained.
- An order of 2^(C t (log t)^(3/2) n) is enough.
- The bound of Theorem 1 for every n ≥ t, where only graphs of pathwidth at most t−2 have to be contained.
- So no single constant c allows order 2^(cn) for every t, which answers Problem 6.3 in the negative.
- The Kostochka–Thomason bound for the number of edges without a K_t minor, which the note cites.

**Not covered**

- The closing remarks of the note about other papers, and its finite check program.

**Different from the text**

- The separator theorem is proved with (t+1)² √n common vertices instead of t^(3/2) √n, which is enough here.
- The constant in Theorem 1 is not given explicitly.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e12946d0f7ad6bc671c54ec8733d41dc9b6c67dc/results/faithful-universal-graphs/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.FaithfulUniversalGraphs` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
