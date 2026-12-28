## Summary

Proves in Lean the written results on [dominating sets and the fractional dichromatic number of tournaments](https://github.com/1337isnot1337/solved-conjectures/tree/414d3d879e4d28c33115fd299acc41449a2d3d99/results/tournament-domination-fractional-dichromatic). They refute Conjectures 4 and 5 of Colinot and Newman. Write γ⁺ for the size of a smallest dominating set and χ for the fractional dichromatic number.

- A tournament on 114 vertices has γ⁺ = 4 and χ ≤ 3. It contradicts Conjecture 5.
- A tournament on 670 vertices has γ⁺ = 5 and χ ≤ 23/6. It contradicts Conjecture 4.
- For all t ≥ 1 and m ≥ 3 there is a tournament with γ⁺ = 3t and χ ≤ t(2 + 1/m).
- So no additive constant repairs Conjecture 4, and a bound γ⁺ ≤ a·χ + b for all tournaments needs a ≥ 3/2.

The status is **complete** (✅). No published theorem is assumed. The checks of squares modulo 19 and 67 run in the Lean kernel, without `native_decide`. The bounds of Colinot–Newman and Kim–Oum are only cited in the text and are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/414d3d879e4d28c33115fd299acc41449a2d3d99/results/tournament-domination-fractional-dichromatic/FORMALIZATION.md).

## Difference from the written proof

The written proof orients some arcs at random. The Lean proof uses an explicit rule instead.

## Checks

- The module compiles with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.TournamentDominationDichromatic` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
