## Summary

Formalizes the two written proofs on [Leray numbers of complexes with tolerance one](https://github.com/1337isnot1337/solved-conjectures/tree/9a3e380f0014fb0197cd596774db80e30eb9d317/results/tolerance-one-leray), the case t = 1 of a conjecture of Kim and Lew. The status is **complete** (✅): no published theorem is assumed.

**Proved**

- If K is d-Leray over a field, then T₁(K) has Leray number at most ⌊(d+3)²/4⌋ − 1, and the bound is attained.
- The bound on intersections of links, which answers Question 6.2 of Selvaraja, with sharpness, and the weaker bound for larger tolerance.
- The colourful Helly theorem that follows.
- The collapsibility version for d = 1 and all t, and for d = 2, t = 1, with sharpness.

**Proved rather than cited**

- Wegner's theorem on collapsible complexes, the Kalai–Meshulam theorem for partition matroids, Dirac's theorem on chordal graphs and Hochster's formula for the regularity.

**Different from the text**

- A direct chain argument replaces Lemmas 4 and 5 on complexes of modules, so those two lemmas are not stated in their generality.

**Not claimed**

- The conjectures that the source leaves open, such as the Leray version for t ≥ 2.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/9a3e380f0014fb0197cd596774db80e30eb9d317/results/tolerance-one-leray/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ToleranceOneLeray` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
