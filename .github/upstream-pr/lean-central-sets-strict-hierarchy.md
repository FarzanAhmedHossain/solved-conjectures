## Summary

Proves in Lean the written results on [four strictly different conclusions of the central sets theorem](https://github.com/1337isnot1337/solved-conjectures/tree/bb131f48c4cedb71b7d1800a5346e2a5b8143242/results/central-sets-strict-hierarchy). The four conditions are the fixed, mixed finite, mixed countable and simultaneous versions.

- Each condition implies the previous one, and no converse holds. This is proved on the positive integers and on the integers, for the identity alone and for all polynomials with zero constant term.
- The separations hold in a strong form. For i = 1, 2, 3 some set of positive integers satisfies condition i for all integer sequences and all integer polynomials with zero constant term, but fails condition i + 1 for positive sequences and the identity, even with arbitrary integer shifts.
- The classical linear formulation on the positive integers, with signed sequences in condition 1, is treated separately.

The status is **complete** (✅) for the written theorems, with nothing assumed. The split formulation of De, Hindman and Strauss is proved equivalent for the semigroup of positive integers, so Question 4.5 is answered in Lean there. General semigroups are not treated. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/bb131f48c4cedb71b7d1800a5346e2a5b8143242/results/central-sets-strict-hierarchy/FORMALIZATION.md).

## Difference from the written proof

One tree construction serves all three examples. A divisibility condition on the rows replaces the polynomial inequalities, so the lemma on input blocks is not needed for the main theorems; it is proved separately. The Hales–Jewett theorem comes from Mathlib.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.CentralSetsHierarchy` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
