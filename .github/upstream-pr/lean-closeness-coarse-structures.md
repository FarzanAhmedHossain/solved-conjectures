## Summary

Proves in Lean the written results on [coarse structures that are not determined by closeness](https://github.com/1337isnot1337/solved-conjectures/tree/76edfece5792e4ae621a9030f01f249395bfa5df/results/closeness-coarse-structures). They answer Problems 2.11 and 2.14 in the list of Banakh and Protasov, in ZFC.

- There are finitary coarse structures on the natural numbers that have the same close pairs of sets as the usual metric structure but are strictly smaller and not metrizable. There are exactly 2^𝔠 of them.
- So both problems have the answer no. This also answers a question of Protasov and Protasova: a metrizable structure is in general not determined by its close pairs.
- If a finitary structure with a countable base has the same close pairs as a smaller cellular structure, then it is cellular. This settles a question of Protasov.
- Two metrizable structures with the same close pairs are equal.

The status is **complete** (✅). No published theorem is assumed. Mathlib has no coarse structures, so the module defines them. The earlier answer to Problem 2.11 under 𝔟 = 𝔠 is background and is not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/76edfece5792e4ae621a9030f01f249395bfa5df/results/closeness-coarse-structures/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ClosenessCoarseStructures` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
