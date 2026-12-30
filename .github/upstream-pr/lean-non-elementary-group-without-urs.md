## Summary

Formalizes the written proof on [uniformly recurrent subgroups](https://github.com/1337isnot1337/solved-conjectures/tree/006ae372cd5efa7914685bf4c2e30ccaff5584d0/results/non-elementary-group-without-urs), the question in the second sentence of Problem 9.5 of the list by Caprace and Monod. The status is **complete** (✅): no published theorem is assumed.

A uniformly recurrent subgroup is a minimal nonempty closed set of closed subgroups that is invariant under conjugation.

**Proved**

- For every prime p ≥ 5 there is a topologically simple, totally disconnected locally compact second countable group that is not elementary and whose only uniformly recurrent subgroups are {1} and the whole group. This answers the question in the negative.
- The example has a closed subgroup with quotient SL₂(ℚ_p), and it is not compactly generated.
- The general form with other starting groups (Remark 4), and Remark 3.
- All numbered steps of the note.
- Facts that the note cites: Serre's lemma for closed subgroups of SL₂(ℤ_p), and that SL₂(ℚ_p) is not elementary.

The proof builds on the existing modules `SimpleElementaryGroupsRank` and `AmenableNonElementaryGroup`.

**Not covered**

- The characterisation asked for in the first sentence of Problem 9.5. The note does not give one either.
- Remark 1, which is a comment.

**Different from the text**

- One case of Lemma 2 uses a pigeonhole argument instead of Lemma 1. Lemma 1 is proved separately.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/006ae372cd5efa7914685bf4c2e30ccaff5584d0/results/non-elementary-group-without-urs/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.NonElementaryGroupWithoutUrs` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
