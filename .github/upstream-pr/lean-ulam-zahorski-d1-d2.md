## Summary

Proves in Lean the written results on [the last open case of the Ulam–Zahorski interpolation problem](https://github.com/1337isnot1337/solved-conjectures/tree/eb8186dcd757aaaa4a7dad4b0c08cc8bb73177ce/results/ulam-zahorski-d1-d2), Problem 6.5 of Ciesielski and Seoane-Sepúlveda.

- Let g be differentiable at every point of a nonempty open set I. Then some C² function on the line agrees with g on a nonempty perfect subset of I.
- So every differentiable function agrees with some twice differentiable function on an uncountable set.
- Whitney's extension theorem is proved for C² functions and compact subsets of the line.
- If g(x) − Lx²/2 is neither convex nor concave on any interval, the second derivative can be chosen equal to L on the perfect set.

The status is **complete** (✅). No published theorem is assumed. The other known cases of the problem, which the text quotes from the literature, are not formalized and not used. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/eb8186dcd757aaaa4a7dad4b0c08cc8bb73177ce/results/ulam-zahorski-d1-d2/FORMALIZATION.md).

## Difference from the written proof

The written proof finds pairs of points with a common tangent line from the least concave majorant. The Lean proof finds them as maximum points of g(x) − mx for a suitable slope m.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.UlamZahorskiD1C2` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
