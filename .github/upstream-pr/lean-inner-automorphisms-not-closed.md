## Summary

Formalizes the written answer to [Problem 5.4 of Caprace and Monod](https://github.com/1337isnot1337/solved-conjectures/tree/77a08ef1dc036836242c02bb98e2500feafc993a/results/inner-automorphisms-not-closed). The status is **complete** (✅): no published theorem is assumed.

**Proved**

- Theorem 1: there are a second countable, non-discrete, compactly generated, topologically simple, totally disconnected locally compact group S and a sequence in S with no convergent subsequence such that conjugation by its terms converges to the identity. So Inn(S) is not closed in Aut(S).
- The same construction for every odd prime p, all numbered lemmas, and Remarks (1) and (2).
- The automorphism group of a second countable locally compact Hausdorff group is Polish.

**Differences from the text**

- Serre's theorem (F2) is neither proved nor used. A free group argument takes its place.
- (F1) is proved for closed subgroups of free pro-p groups of finite rank, which covers the construction.
- The topology on G is defined directly from an open subgroup, not through a general fact on amalgams.

**Not covered**

- Remark (3) and the remarks on earlier work.

Another construction for the same problem is part of the separate entry on sticky subgroups. The two proofs are independent.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/77a08ef1dc036836242c02bb98e2500feafc993a/results/inner-automorphisms-not-closed/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.InnerAutomorphismsNotClosed` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
