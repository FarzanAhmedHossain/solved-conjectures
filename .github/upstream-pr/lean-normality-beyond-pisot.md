## Summary

Formalizes the five written proofs on [pointwise normality in arbitrary real bases](https://github.com/1337isnot1337/solved-conjectures/tree/4340c732f602a79043edd4c3e55ab341de81865f/results/normality-beyond-pisot). The status is **complete** (✅): no published theorem is assumed.

**Proved** for every real base b > 1 and every C¹ diffeomorphism f of the line: the greedy base-b orbit of f(x) has the Rényi–Parry distribution at μ-almost every x in each of these cases.

- **Positive entropy.** μ is ergodic for the greedy map in a base a with log a / log b irrational and has positive entropy, or it is invariant and almost every ergodic component has positive entropy.
- **Scenery.** The magnifications of μ generate a nontrivial distribution on which magnification by b is ergodic. The equivalent condition on the spectrum is proved too.
- **Self-similar measures.** μ is atomless and self-similar, overlaps and negative ratios are allowed, and log|r| / log b is irrational for at least one ratio r.

The middle-third Cantor probability in base 3/2 is an example. The facts on greedy cylinders, the branch lemma and the entropy criterion for resampling are proved as well.

**Different from the text**

- The self-similar case uses two words with the same ratio and weight and independent coin flips, instead of the disintegration of Algom, Baker and Shmerkin.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/4340c732f602a79043edd4c3e55ab341de81865f/results/normality-beyond-pisot/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.NormalityBeyondPisot` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
