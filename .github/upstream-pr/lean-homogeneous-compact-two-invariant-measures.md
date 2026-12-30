## Summary

Formalizes the written proof on [invariant measures of homogeneous compact spaces](https://github.com/1337isnot1337/solved-conjectures/tree/585b58619a2d3462bb30795fe016d3fdbc81be31/results/homogeneous-compact-two-invariant-measures). The status is **complete** (✅): no published theorem is assumed.

**Proved**

- There is a compact Hausdorff space X that is zero-dimensional, separable, first countable and not metrizable, in which any two points are exchanged by a homeomorphism. The Radon probability measures on X that are invariant under all homeomorphisms form a segment with two different end points. This is the negative answer to Fremlin's Problem 442Z.
- The Cantor set has two different atomless probability measures whose common group of homeomorphisms is transitive. This answers Problem FK.
- On a compact zero-dimensional second countable Hausdorff space without isolated points, no probability measure is invariant under all homeomorphisms.
- Every numbered lemma of the note, and Brouwer's characterization of the Cantor set.

**Not covered**

- The bibliographical remarks. Problem 442Z for metrizable spaces is answered neither in the note nor here.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/585b58619a2d3462bb30795fe016d3fdbc81be31/results/homogeneous-compact-two-invariant-measures/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.HomogeneousCompactTwoInvariantMeasures` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
