## Summary

Formalizes the written theorem on [squares of totally real quintics of even discriminant](https://github.com/1337isnot1337/solved-conjectures/tree/fb4fc3ddc08941294a04598f54c6499ff6c5cee2/results/quintic-squares). All of the written theorem is proved (✅), and no published theorem is assumed. The theorem is itself a partial result on Elgamal's Conjecture 21, whose odd-discriminant case stays open.

**Proved**

- If f is a monic irreducible integer polynomial of degree five with only real roots and even discriminant, then f² is the characteristic polynomial of a symmetric integer matrix of order ten.
- The examples and checks of the review: the family X(X² − 4a²)(X² − 16a²) − 2, and the quintic of 4cos(2π/11), whose field has odd discriminant.
- Elkies' theorem for even rank: a positive definite unimodular lattice is standard or has a short characteristic vector. The proof uses theta series.

**Differences from the text**

- The text takes a prime ideal from Chebotarev's theorem and the narrow Hilbert class field. Lean proves a weaker statement that suffices, by comparing two L-series near s = 1. Neither of the two cited theorems is formalized.
- The lattice is written as a sum of two ideals with a binary form of determinant one.

**Not covered**

- Quintics of odd discriminant.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/fb4fc3ddc08941294a04598f54c6499ff6c5cee2/results/quintic-squares/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.QuinticSquares` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
