## Summary

Proves in Lean the written results on [intersecting families with distinct set sizes](https://github.com/1337isnot1337/solved-conjectures/tree/3b104332179fd0a2a8b2d2175f975a4750fe7e37/results/distinct-size-fractional-families), for every rational 0 < θ < 1:

- **Theorem 1.** For r ≥ 3, the largest r-closed θ-intersecting family on n points whose members have distinct sizes has order exactly √(n log log n). The constants do not depend on r, and one family attains the lower bound for all r at once.
- Question 4.4 has the answer no (the maximum is not O(√n)), and Question 4.5 has the answer yes (it is o(n)).
- **Theorem 2.** A family of distinct sizes in which every member is exceptional has at most 2√(3(1−θ)n/θ) + 1 members. For families exceptional in the sense of the source paper, distinct sizes are proved and not assumed.

The status is **complete** (✅). The remarks in Section 7 and the finite Python check are not formalized. Some internal constants differ from the text; the statements do not. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/3b104332179fd0a2a8b2d2175f975a4750fe7e37/results/distinct-size-fractional-families/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.DistinctSizeFractionalFamilies` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
