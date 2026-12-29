## Summary

Formalizes the written result on [Bugeaud's self-normality question for Cantor parameters](https://github.com/1337isnot1337/solved-conjectures/tree/3d858d50161484d6e74e5ee22d672ef0939f1bbd/results/bugeaud-cantor-self-normal). It answers Problem 10.60 of Bugeaud's book.

The status is **partial** (🟡), because one published theorem is assumed. This is Theorem 7.2 of Shmerkin (Annals of Mathematics 189, 2019) on the dimension of convolutions of self-similar measures. It is the explicit hypothesis `ShmerkinConvolution`, stated in the generality of the source.

**Proved from this hypothesis**

- **Cantor parameters.** For almost every t for the Cantor probability, 1 + t is self-normal: every finite block of digits occurs in the greedy expansion of 1 in base 1 + t with the frequency given by the invariant probability.
- **Parameter theorem.** The general form for self-similar parameter laws with exponential separation, for a varying base and for a fixed base with a varying starting point.
- **Fixed-base theorem.** An invariant probability that is absolutely continuous with respect to a mixture of affine images of the self-similar law is the absolutely continuous invariant probability, when log b / log r is irrational.

**Proved without it**

- Existence and uniqueness of the absolutely continuous invariant probability.
- The counting lemma for digit words with biased frequencies, and the branch and moment estimates of the parameter theorem.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/3d858d50161484d6e74e5ee22d672ef0939f1bbd/results/bugeaud-cantor-self-normal/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BugeaudCantorSelfNormal` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
