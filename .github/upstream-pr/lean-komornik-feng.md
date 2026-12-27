## Summary

Removes the assumed hypothesis from the Lean work on [Komornik's upper gap conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/91de9a0b9203a705c894a9158496a68bd93780fc/results/komornik-upper-gaps):

- `FengInput` (Feng's Theorem 1.4), which `KomornikSquarePisot` takes as a hypothesis, is now proved;
- for every integer m ≥ 1 and real 1 < q ≤ √(m+1), the gaps of the digit spectrum tend to zero exactly when q is not a Pisot number;
- the published results used on the way (parts of Feng's theorems and of Akiyama–Komornik) are proved from Mathlib.

The status **stays partial** (🟡): the conjecture is open above √(m+1), and the other written pages in the folder are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/91de9a0b9203a705c894a9158496a68bd93780fc/results/komornik-upper-gaps/FORMALIZATION.md). These published results are supporting work for the existing entry, not new results.

## Checks

- `lake build Conjectures.KomornikFeng` succeeds with narrow imports.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.KomornikFeng` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row, `CONTENTS.md`, the landing page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the statements adversarially against arXiv:1109.1407 and arXiv:1103.4508. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search). No Lean proof of Feng's theorem was found.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
