## Summary

Proves in Lean the written result on [liftings that respect coordinates](https://github.com/1337isnot1337/solved-conjectures/tree/dbb5c86723d19c57e0c3911a8e54337b9cea366e/results/liftings-respect-coordinates). It answers Problem 346Z(a) in Volume 3 of Fremlin's *Measure Theory*.

- **Theorem.** For every family of probability spaces, the completed product measure has a lifting θ such that θE depends only on the coordinates in J whenever E does. One lifting works for all sets J of coordinates. There is no condition on the index set or on the factors.
- **Biased coin.** The case with probabilities 1/3 and 2/3 that Fremlin names is stated as an instance.
- **Steps of the proof.** The reduction to finitely many points and the compatible lower densities are proved in full, as is the example of sequences of countable discrete spaces.
- **Functions.** The lifting extends to essentially bounded functions and still respects coordinates. It also induces compatible liftings on all partial products.

The status is **complete** (✅). No published theorem is assumed. The written proof uses Maharam's theorem, and the Lean proof replaces it by a direct construction. The product is Mathlib's infinite product measure with its completion. The page explains why this is Fremlin's product measure, and that comparison is not a Lean theorem. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/dbb5c86723d19c57e0c3911a8e54337b9cea366e/results/liftings-respect-coordinates/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.LiftingsRespectCoordinates` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
