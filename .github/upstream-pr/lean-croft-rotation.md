## Summary

Proves in Lean both written results on [Croft's question on rotating a body inside a convex set](https://github.com/1337isnot1337/solved-conjectures/tree/9cf9c312d1cfd0ea1551a554283ab7e103cc0cb3/results/croft-rotation).

Suppose a convex body K contains a translate of every rotated copy of S. Croft asked whether any copy of S in K can be moved into any other by a continuous rigid motion within K.

- **The answer is no in every dimension d ≥ 3.** The body S can be a convex body of revolution as close to the unit ball as desired. Some copies of S in K can never change the direction of their axis. The case d = 3 is Question 5.1 of Janzer.
- **The answer is yes for every d ≥ 2 if S is the convex hull of a compact family of balls centred on a line.** Examples are segments, hulls of two balls and ellipsoids of revolution that are longer along their axis. This answers Janzer's Question 5.2.
- These hulls are characterized by their support functions.

The status is **complete** (✅). No published theorem is assumed. Janzer's theorems for the plane and for d ≥ 4 are not used and not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/9cf9c312d1cfd0ea1551a554283ab7e103cc0cb3/results/croft-rotation/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.CroftRotation` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
