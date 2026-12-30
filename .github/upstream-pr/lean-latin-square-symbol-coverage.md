## Summary

Formalizes the written proofs on [submatrices of Latin squares containing every symbol](https://github.com/1337isnot1337/solved-conjectures/tree/3bb0d4c4c7e44bbbcf43ebf62542c3f848357a80/results/latin-square-symbol-coverage). The status is **partial** (🟡): the three-orientation results assume one published theorem.

**Proved with no assumption**

- The asymptotics for prescribed dimensions and for a prescribed number of rows.
- s(n) is asymptotic to √(n log n / 2), with explicit second-order bounds.
- The upper bound on 3n − Γ(n).

**Assumed, as an explicit hypothesis**

- The triangle decomposition theorem of Barber, Kühn, Lo, Osthus and Taylor, Theorem 1.2(i) with r = 3. It is used for the random-square lemma, the simultaneous bounds and the lower bound on 3n − Γ(n).

**Not covered**

- The finite computations of the review.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/3bb0d4c4c7e44bbbcf43ebf62542c3f848357a80/results/latin-square-symbol-coverage/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.LatinSquareSymbolCoverage` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
