## Summary

Proves in Lean the written result on [accumulation points of blowup thresholds](https://github.com/1337isnot1337/solved-conjectures/tree/c3c242c5263c3483f2ed1d17228e353281b2c38e/results/blowup-threshold-accumulation-points), Conjecture 4.7 of Huang and Liu.

The blowup threshold of a graph H is the infimum of the α ≥ 0 for which one finite H-free graph F has the following property. Every maximal H-free graph on n vertices with minimum degree at least αn is a blowup of F.

- For all m, k ≥ 2 an explicit graph H(m, k) has blowup threshold less than (m−1)/m and at least (m−1)/m − 1/(m(2k−1)).
- So for every m ≥ 2 the number (m−1)/m is the limit of pairwise distinct blowup thresholds of graphs with chromatic number at least 3. The graphs can be taken with chromatic number exactly m + 1.
- Both statements also hold when F need not be H-free.

The status is **complete** (✅). No published theorem is assumed. The written proof cites the Erdős–Simonovits stability theorem. The case it needs is proved here from the minimum-degree Erdős–Stone theorem in Mathlib. The definitions come from the module BlowupThresholdInterval. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/c3c242c5263c3483f2ed1d17228e353281b2c38e/results/blowup-threshold-accumulation-points/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BlowupThresholdAccumulationPoints` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
