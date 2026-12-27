## Summary

Proves in Lean the written theorems on [Ruzsa's exponent gap for higher sumsets](https://github.com/1337isnot1337/solved-conjectures/tree/99ec223c67f1c16143678fd784ec6a00b5ae82ff/results/ruzsa-higher-sumsets):

- for finite sets in a nontrivial torsion-free abelian group with |A| = m and |A+B| = m+D, the largest value of |A+2B| − |A+B| has order D^(3/2) for 1 ≤ D ≤ m;
- the two-sided bounds for every pair of orders r < h, in both size ranges, and which pairs (m, D) occur;
- prescribed sizes of iterated sumsets;
- Plünnecke's inequality from order r to order h for a subset, following Petridis, since Mathlib has the case that starts at order one.

The status is **complete** (✅) for the written theorems. Formula (2) of the exact-size note and one stronger side claim of its Section 4 are not stated separately; see [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/99ec223c67f1c16143678fd784ec6a00b5ae82ff/results/ruzsa-higher-sumsets/FORMALIZATION.md). No published theorem is assumed.

## Checks

- `lake build Conjectures.RuzsaHigherSumsets` and a strict compile under `-M4500` succeed, with narrow imports.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.RuzsaHigherSumsets` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no existing proof.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
