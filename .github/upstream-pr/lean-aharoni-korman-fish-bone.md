## Summary

Formalizes the written proof of [Aharoni and Korman's fish bone conjecture for bounded width](https://github.com/1337isnot1337/solved-conjectures/tree/6ee187672a89fc377f884385640436e5548b4779/results/aharoni-korman-fish-bone). The status is **complete** (✅): no published theorem is assumed.

**Proved**

- Let P be a partially ordered set, of any cardinality and in any universe, whose antichains have at most w elements. Then P has a chain C and a partition into antichains that all meet C. Each of them meets C in exactly one element.
- For the same posets and every infinite cardinal κ there is a set T whose elements are exactly those incomparable to fewer than κ elements of T.
- Every numbered lemma and proposition of the note.
- The results the note cites in its proofs: Dilworth's theorem for infinite posets, Kőnig's lemma in the form used, and Zaguia's theorem on posets in which every element is incomparable to finitely many others.

The finite Dilworth theorem already in this repository is reused. The note credits the countable case to Shan Chenxi, who reports a Lean proof of that case. It was not used here.

**Not covered**

- The remarks on earlier work, including the counterexample for posets that only have no infinite antichain.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/6ee187672a89fc377f884385640436e5548b4779/results/aharoni-korman-fish-bone/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.AharoniKormanFishBone` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
