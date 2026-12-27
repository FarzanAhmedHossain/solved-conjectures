## Summary

Proves in Lean the [written theorems](https://github.com/1337isnot1337/solved-conjectures/blob/eeddfaae7ff88c56f3bfd836b3295370a3638532/results/best-marbach-stones-wanless/COVER-PARITY.md) on [small covers of Latin squares](https://github.com/1337isnot1337/solved-conjectures/tree/eeddfaae7ff88c56f3bfd836b3295370a3638532/results/best-marbach-stones-wanless):

- Conjecture 1 of Best, Marbach, Stones and Wanless: for a Latin square of even order n, the number of transversals is congruent modulo four to twice the number of covers of size n+1, and to twice the number of minimal ones;
- the extension to arrays with constant line parity, with Latin hypercubes as a case;
- the supporting identities and consequences.

The status is **complete** (✅) for the written theorems. The finite enumerations and `check_cover.py` are not reproduced. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/eeddfaae7ff88c56f3bfd836b3295370a3638532/results/best-marbach-stones-wanless/FORMALIZATION.md). No published theorem is assumed.

## Checks

- `lake build Conjectures.BestMarbachStonesWanless` succeeds with narrow imports.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BestMarbachStonesWanless` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide, the dated receipts note and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages and the source paper (arXiv:1712.02460). This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search). No Lean proof of this conjecture was found. The Lean code cited on the sources page proves different conjectures, on parity of transversals.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
