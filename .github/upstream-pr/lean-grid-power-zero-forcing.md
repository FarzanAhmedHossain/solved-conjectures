## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/639cd004d59a15f2d64c57531dc125b97fe1f7e3/results/grid-power-zero-forcing/PROOF.md) on [zero forcing in powers of grids](https://github.com/1337isnot1337/solved-conjectures/tree/639cd004d59a15f2d64c57531dc125b97fe1f7e3/results/grid-power-zero-forcing):

- the zero forcing number and maximum nullity of the k-th power of the b by l grid are k·min(b,l) when k+1 ≤ max(b,l);
- the printed conjecture holds exactly when b ≤ l, and the range in the theorem is best possible;
- Lemmas 1 to 5, the upper bounds and the remarks, including the one-variable obstruction.

The status is **complete** (✅) for the written results. The computer checks in `check_exact.py` are not formalized and the proofs do not use them. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/639cd004d59a15f2d64c57531dc125b97fe1f7e3/results/grid-power-zero-forcing/FORMALIZATION.md). No published theorem is assumed.

## Checks

- `lake build Conjectures.GridPowerZeroForcing` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.GridPowerZeroForcing` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages and the source preprint. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search). The only related public Lean found is the recorded counterexample at (3,2,1), cited on the review page, which is not this theorem.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
