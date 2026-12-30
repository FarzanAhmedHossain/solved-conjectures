## Summary

Formalizes the written proof on [topologically simple elementary groups](https://github.com/1337isnot1337/solved-conjectures/tree/40191de1a074e940d9c2a0b63ed67b357a6e8e58/results/simple-elementary-groups-rank). The status is **complete** (✅): no published theorem is assumed.

**Proved**

- Every elementary group in the sense of Wesolek is a quotient of a closed subgroup of a topologically simple elementary group whose decomposition rank is at least as large.
- Some topologically simple elementary group has rank at least ω+1. So the question in Problem 9.3 of Caprace and Monod, whether all of them have rank 2, has the answer no.
- Topologically simple elementary groups have arbitrarily large countable rank. The ones of rank greater than 2 are not compactly generated.
- All numbered lemmas of the note, and the facts on Thompson's group that the proof uses.

The theory of elementary groups comes from the existing module `AmenableNonElementaryGroup`.

**Not covered**

- The characterisation of topologically simple elementary groups that the problem also asks for. The note leaves it open.
- In Remark 1, the connection with the classification of Reid and Wesolek, and the existence of elementary groups of rank exactly ωⁿ+2, which the note cites from e Silva. The Lean proof uses groups of arbitrarily large rank instead.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/40191de1a074e940d9c2a0b63ed67b357a6e8e58/results/simple-elementary-groups-rank/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.SimpleElementaryGroupsRank` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
