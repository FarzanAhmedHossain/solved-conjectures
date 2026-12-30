## Summary

Formalizes the written proof on [sequences of chief factors](https://github.com/1337isnot1337/solved-conjectures/tree/60bb07799added5f4ed3cebf6e86ed8a512e8412/results/elementary-self-chief-factor), Question 8.25 of Reid and Wesolek. The status is **complete** (✅): no published theorem is assumed.

A chief factor of a topological group is a quotient of two closed normal subgroups with no closed normal subgroup strictly between them.

**Proved**

- There is a topologically characteristically simple elementary group P of rank greater than ω+1, not of semisimple type, with a robust non-abelian chief factor isomorphic to P.
- So passing again and again to a robust non-abelian chief factor need not stop, even if every group is elementary. This answers both parts of the question.
- Such groups exist with rank above any given countable ordinal, and they are of stacking type.
- Lemmas 1 to 4 and the three remarks of the note.

The proof builds on the existing modules `AmenableNonElementaryGroup` and `SimpleElementaryGroupsRank`.

**Different from the text**

- The first group comes from the repository's own construction of elementary groups of large rank instead of the literature.
- The facts that the note cites from Reid and Wesolek are replaced by direct proofs of what is needed. Their general theorems are not formalized.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/60bb07799added5f4ed3cebf6e86ed8a512e8412/results/elementary-self-chief-factor/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ElementarySelfChiefFactor` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
