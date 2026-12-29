## Summary

Proves in Lean the written result on [blocks for generalized crowns](https://github.com/1337isnot1337/solved-conjectures/tree/e0a906ed412b9d6067be2760dffc1631b64c8dee/results/ramani-crown-blocks). It answers the last question of Ramani's Problem 10.1: is the ratio q/h of the truncated plane optimal for some odd prime power q and 2 ≤ h < q? It never is.

- For every order q of a projective plane and 2 ≤ h < q, the optimal ratio is at least q/h + 1/q.
- If h² ≥ q(q−h), this is an upper bound, whether or not a plane exists, except for q = 8 and h = 5.
- In that range the optimal pairs are exactly the lines avoiding a point together with h lines through it, for some plane of order q.
- For q = 8 and h = 5 the optimum is 64/37. The optimal pairs come from ten lines with no three concurrent.
- The linear Turán number of the crown is at least (q/h + 1/q)n − O(√n). Ramani's transfer from blocks to hypergraphs is proved, not assumed.
- Attaining the ceiling (q+1)/h requires h | q.

The status is **complete** (✅). No published theorem is assumed, and there is no computer search. Three questions stay open, as in the written proof: the unrestricted Turán number, the ratio below the range, and whether the ceiling is attained for odd q with h | q. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e0a906ed412b9d6067be2760dffc1631b64c8dee/results/ramani-crown-blocks/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.RamaniCrownBlocks` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
