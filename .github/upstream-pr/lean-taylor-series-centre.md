## Summary

Formalizes the written proof on [absolutely convergent Taylor series and the choice of the centre](https://github.com/1337isnot1337/solved-conjectures/tree/64137bab5edf08fafe47aba5d3603356c921944c/results/taylor-series-centre), Problem 5.21 of Hayman and Lingham. The status is **complete** (✅): no published theorem is assumed.

**Proved**

- For every nonempty finite subset E of the unit disc there is an analytic function whose Taylor series, after the Möbius change of centre to w, converges absolutely exactly for w outside E.
- There is a bounded univalent function whose set of good centres contains 0 and has area 0.
- The answers to both questions of the problem, and all four lemmas of the note.

**Different from the text**

- The univalent function is not the one in the note. Lean uses a simpler series whose real-part bound gives injectivity, so the recalled facts on the positive-area boundary construction are not needed. The statement proved is the same.
- Some proofs of the lemmas are different, and formulas (2), (3), (4) and (7) are steps inside proofs rather than separate statements.

**Not covered**

- The remarks in Section 5 of the note.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/64137bab5edf08fafe47aba5d3603356c921944c/results/taylor-series-centre/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.TaylorSeriesCentre` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
