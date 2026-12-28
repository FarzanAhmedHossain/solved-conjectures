## Summary

Proves in Lean the written results on [thin subsets of groups of cardinality ℵ₁](https://github.com/1337isnot1337/solved-conjectures/tree/afe0a90302d90a8154cbcea43438599384daf9ac/results/thin-subsets-aleph-one). They answer Problem 6.10 in the list of Banakh and Protasov, in ZFC.

A subset T of a group is n-thin if for every finite set F of group elements all but finitely many x in T have at most n − 1 other points of T among the elements gx with g in F. The problem asks whether every n-thin subset of a group of cardinality ℵ₁ can be partitioned into n thin (1-thin) subsets.

- The answer is no for every n ≥ 2. There is one group G of cardinality ℵ₁ such that G × ℤ has a counterexample for each n ≥ 2.
- G itself has a 2-thin subset that is a union of three thin subsets but not of two.
- The definition of n-thin sets is proved equivalent to the one in the source, which uses the finitary coarse structure of the group.

The status is **complete** (✅). No published theorem is assumed. The results of other authors that the landing page quotes are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/afe0a90302d90a8154cbcea43438599384daf9ac/results/thin-subsets-aleph-one/FORMALIZATION.md).

## Difference from the written proof

Mathlib has HNN extensions with one stable letter only. The group is built as an amalgamated product of such extensions, and Lean proves that it has the universal property of the written presentation. Britton's lemma for several stable letters is proved too.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ThinSubsetsAlephOne` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
