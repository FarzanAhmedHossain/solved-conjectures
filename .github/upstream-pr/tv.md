This formalizes part of the repository's own results on [Polyanskii's no-dimensional Tverberg problems](https://github.com/1337isnot1337/solved-conjectures/blob/24247cba37b07277988b9667ffb60cd6db67e0f8/results/polyanskii-banach-tverberg/PROOF.md).

[`BanachTverberg.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/24247cba37b07277988b9667ffb60cd6db67e0f8/lean/Conjectures/BanachTverberg.lean) proves:

- in every real normed space, balls of radius `(k − 1)/k · D` meet all parts, in both diameter normalizations;
- for bounded continuous functions the radius `D/2` suffices, and on every infinite normal T₁ space it is needed, which covers `ℓ∞` and `C([0,1])`;
- in finite-dimensional `ℓ₁` the radius `(k − 1)/(2(k − ⌊k/2⌋)) · D` is needed, and for even `k` the constant is exactly `(k − 1)/k`.

Not formalized: `c₀`, the embedding into `ℓ₁` and `L₁([0,1])`, the odd-`k` Jung constant, bounds and limit, the inter-color `ℓ₁` lower bounds and the maximizing spaces of Open Problem 29. The status is partial. The inter-color `ℓ∞` value was proved earlier by Barabanshchikova, Ivanov and Polyanskii, as the result's sources record. See the [scope](https://github.com/1337isnot1337/solved-conjectures/blob/24247cba37b07277988b9667ffb60cd6db67e0f8/results/polyanskii-banach-tverberg/FORMALIZATION.md), which also records the search for existing Lean.

The ranked README row (259) changes from ⬜ to 🟡, and the count line to 108 partial and 59 none, relative to the current main. Other open pull requests from this fork (#3934–#3936) also change that line, so it needs recounting at merge.

Checks run locally: `scripts/verify_lean_target.py` on seven theorems (strict source, standard axioms only, stock-kernel replay), `check_readme_verification.py` and `check_lean_docs.py`. The full `scripts/verify_lean.sh` and hosted math rendering were not run locally. No independent review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
