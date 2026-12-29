## Summary

Proves in Lean the written result on [joint normality in Pisot bases](https://github.com/1337isnot1337/solved-conjectures/tree/8b72c32d574e480d63027986510a6925ca992b35/results/pisot-rajchman-normality). It answers Algom's Problem 4.3 with yes: almost every point of a self-similar Rajchman measure without atoms is normal in every Pisot base.

- For finitely many distinct Pisot bases, the greedy orbits of almost every point equidistribute jointly, with the product of the Rényi–Parry measures as limit. This stays true after changes of variables that may differ from base to base.
- The condition is sharp. At each base the measure must be Rajchman or some contraction ratio must have an irrational logarithm. This is equivalent to joint normality under all invertible affine changes of the starting point.
- A base b > 1 is Pisot exactly when every atomless self-similar Rajchman measure is pointwise normal in base b. For other bases, such as √2, there are counterexamples of dimension arbitrarily close to one.
- The product criterion, the theorem on conditional averages and both constructions from the supporting notes are proved.

The status is **complete** (✅). No published theorem is assumed. Pisot's theorem on square-summable distances is proved. Brémont's theorem is proved for equal contraction ratios, the only case that the written proof uses. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/8b72c32d574e480d63027986510a6925ca992b35/results/pisot-rajchman-normality/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PisotRajchmanNormality` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
