## Summary

Proves in Lean the written results on [Beringer's Conjecture B](https://github.com/1337isnot1337/solved-conjectures/tree/a0db7f97ead475db07efd5dae38d43c641a7cca2/results/beringer-conjecture-b). The conjecture says that a digraph is safe if all its subdivisions are strongly kernel-perfect. It is false.

- Zeng's countable digraph has no directed cycle and is dangerous: some Boolean network on it has no fixed point. This is Zeng's theorem, and it is proved here too.
- Every subdigraph of every subdivision of that digraph has a kernel.
- The refutation holds in every universe.
- The converse of the conjecture is true.
- A subdivision of a digraph is safe exactly if the digraph is safe (Beringer's Proposition 2.7.3).

The status is **complete** (✅). No published theorem is assumed. Zeng's theorem on digraphs with at most countably many ends is only mentioned in the text and is not formalized. His Question (1) stays open. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/a0db7f97ead475db07efd5dae38d43c641a7cca2/results/beringer-conjecture-b/FORMALIZATION.md).

## Difference from the written proof

Lemma 1 is proved for every digraph. This gives the converse of the conjecture directly.

## Checks

- The module compiles with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BeringerConjectureB` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
