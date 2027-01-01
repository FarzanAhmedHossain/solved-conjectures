## Summary

Formalizes the written negative answer to [Question 3 of Barnea, Ershov and Weigel on sticky subgroups](https://github.com/1337isnot1337/solved-conjectures/tree/581a92e5342d4efbf902b6afd61bcded57a954ff/results/sticky-subgroups-not-open). The status is **complete** (✅): no published theorem is assumed.

**Proved**

- Theorem 1: for every prime p there are a compactly generated topologically simple group G, a compact open subgroup W and an infinite closed normal subgroup W₀ of W that is sticky, with W/W₀ isomorphic to the p-adic integers. So W₀ is not open.
- Theorem 2: G has a proper dense normal subgroup S that is simple as an abstract group, and S has a topology in which its inner automorphisms do not form a closed subgroup. These are examples for Problems 5.3 and 5.4 of Caprace and Monod.
- All numbered lemmas, and the facts on Thompson's group V that the written proof cites.

**Differences from the text**

- The theorem of Barnea, Ershov and Weigel on open centralisers is proved only for W, which is all that is used.
- The proof that Inn(S) is not closed uses the density of S in G instead of Polish groups.

**Not covered**

- The remarks on the history of the two problems of Caprace and Monod.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/581a92e5342d4efbf902b6afd61bcded57a954ff/results/sticky-subgroups-not-open/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.StickySubgroups` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
