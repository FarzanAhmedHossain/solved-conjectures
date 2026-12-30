## Summary

Formalizes the written proof on [simple sections of non-elementary groups](https://github.com/1337isnot1337/solved-conjectures/tree/bc29b49e1b98cad5b8b17f0645e1f3859033c5df/results/non-elementary-group-without-simple-sections), Problem 9.2 of the list by Caprace and Monod and Problem 19.70 of the Kourovka Notebook. The status is **complete** (✅): no published theorem is assumed.

A section of a group is a quotient of a closed subgroup by a closed normal subgroup.

**Proved**

- There is a compactly generated, totally disconnected locally compact second countable group that is not elementary and has no section that is non-discrete, compactly generated and topologically simple. This answers both problems in the negative.
- Every group of this kind that maps continuously and injectively to the example has no such section either (Remark 1).
- Every numbered step of the note: the construction of the group and its topology, the proof that it is not elementary, and the analysis of simple quotients.

The facts on elementary groups that the note cites are theorems of the existing module `AmenableNonElementaryGroup`.

**Not covered**

- Remarks 2 and 3 of the note, which are comments on related problems and open questions.

**Different from the text**

- Lemma 6 is stated a little more generally, and Lemma 7 uses an induction over a finite set instead of a minimal choice.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/bc29b49e1b98cad5b8b17f0645e1f3859033c5df/results/non-elementary-group-without-simple-sections/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.NonElementaryGroupWithoutSimpleSections` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
