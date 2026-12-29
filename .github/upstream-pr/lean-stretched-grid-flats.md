## Summary

Proves in Lean the written result on [the depth of flats in the stretched grid](https://github.com/1337isnot1337/solved-conjectures/tree/e99aa94751f0192d3b0ca90a2e29a4b0fa5d01a5/results/stretched-grid-flats), a conjecture of Bukh and Nivasch from 2012. The depth of a flat in a finite set of points is the least number of these points in a closed halfspace that contains the flat.

- **Stretched grid.** For 0 ≤ k ≤ d − 1 and ε > 0, every k-flat in the stretched grid with m^d points has depth at most ((k+1)/(k+d+1) + ε) m^d once m is large.
- **Sharper bound for another set.** For every n there is a set of n points in which every k-flat has depth at most (k+1)/(k+d+1)·n + 2^d − 1. One set works for all k.
- **Centerflat conjecture.** The constant in this conjecture cannot be larger than (k+1)/(k+d+1).
- The gluing lemma and the proposition on families of affine functions are proved over every ordered field.

The status is **complete** (✅). No published theorem is assumed. The existence of flats of this depth in every point set is not claimed. It is open for 1 ≤ k ≤ d − 3. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e99aa94751f0192d3b0ca90a2e29a4b0fa5d01a5/results/stretched-grid-flats/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.StretchedGridFlats` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
