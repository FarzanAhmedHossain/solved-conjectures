## Summary

Formalizes the written proof on [multi-word-representability](https://github.com/1337isnot1337/solved-conjectures/tree/96e032ef19eaaaf6bc6a1a49a3ac00d271a414fa/results/multi-word-representability), four questions of Kenkireth, Sajith and Sasidharan. The status is **complete** (✅): no published theorem is assumed.

A graph is word-representable if some word over its vertices has the property that two letters alternate exactly when they are adjacent. Here μ(G) is the least number of word-representable graphs with union G, and c(G) is the same number for comparability graphs.

**Proved**

- **Question 1:** for lexicographic products the sum μ(G₁)+μ(G₂) occurs for every pair of values, and the maximum also occurs in the open range. The three numbers μ(G₁), μ(G₂) and c(G₂) do not determine μ(G₁∘G₂).
- **Question 2:** no. The number c is unbounded on minimal non-word-representable graphs.
- **Question 3:** yes. Every minimal non-word-representable G₁ has a partner G₂ with μ(G₁∘G₂) = 3.
- **Question 4:** no, for every value of μ(G) ≥ 2.
- The statement on corona products, and the bounds of the three authors for both products.

**Not covered**

- A general formula for μ(G₁∘G₂). The note does not give one.
- The remarks in Section 5 of the note.

**Different from the text**

- Theorem 1 uses a random graph with other parameters and a different expansion argument, so Lemmas 4 and 5 of the note are not stated in Lean.
- The building blocks come from Theorem 1 instead of the graphs of Suk and Tomon. The note names this alternative.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/96e032ef19eaaaf6bc6a1a49a3ac00d271a414fa/results/multi-word-representability/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.MultiWordRepresentability` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
