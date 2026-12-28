## Summary

Proves in Lean the written results on [Alon's question on eliminating cycles in the torus](https://github.com/1337isnot1337/solved-conjectures/tree/439de236eddffa4c72c217c0c290adc4fd8b88ae/results/alon-torus-spine). A spine is a set of vertices that meets every cycle whose lift to the integer lattice is not closed.

- Theorem 1 is proved with its explicit constants for every side m ≥ 3 and dimension d ≥ 1. In particular a spine has at least (1/5) log(2d+1) m^(d−1) vertices when m ≥ (10d+2) log(2d+1).
- No absolute constant times m^(d−1) bounds the smallest spine, which answers Alon's question.
- Corollary 2 is proved with both bounds: the exact order is (log d) m^(d−1) for m ≥ d^ε.

The status is **complete** (✅) for the written theorems, with nothing assumed. Alon's upper bound, which the text cites, is proved here for all sides, odd and even. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/439de236eddffa4c72c217c0c290adc4fd8b88ae/results/alon-torus-spine/FORMALIZATION.md).

## Difference from the written proof

The upper bound uses a greedy choice of translates by averaging in place of Alon's random sequence, and it does not need the step from even to odd sides. The integral over levels in the lower bound becomes the choice of one good level.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.AlonTorusSpine` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
