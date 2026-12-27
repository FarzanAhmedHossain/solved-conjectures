## Summary

Proves in Lean the written results on [Kaul–Reiniger graph packing questions](https://github.com/1337isnot1337/solved-conjectures/tree/e8c6239975e4959f8f4bfe1973ec956973771696/results/kaul-reiniger-graph-packing):

- the classification of non-packing pairs at equality in the degree-sum theorem, including the forest case, with the Kaul–Reiniger degree-sum theorem proved rather than assumed;
- the classification at the next integer in the forest leaf bound;
- the failure of the logarithmic truncation, the criterion for the number of terms and the extension theorem.

The status is **complete** (✅) for the written results. The finite checks in `check.py`, the review notes and the statements about the literature are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e8c6239975e4959f8f4bfe1973ec956973771696/results/kaul-reiniger-graph-packing/FORMALIZATION.md). No published theorem is assumed.

The leaf-bound proof differs from the written one: it does not use Theorem 4 of Kaul and Reiniger or Dirac's theorem. The Tutte–Berge barrier lemma is reused from the existing `GeneralPositionNordhausGaddum` module.

## Checks

- `lake build Conjectures.KaulReinigerGraphPacking` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.KaulReinigerGraphPacking` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/` and public Lean code (a bounded search). No Lean proof of these results was found.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
