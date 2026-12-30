## Summary

Formalizes the written proof on [packing and covering constants of separable and super-reflexive spaces](https://github.com/1337isnot1337/solved-conjectures/tree/d6006f990381944f4e4dd45ec64c49e2a188b3a0/results/separable-packing-constant), both questions in Problem 7.5 of De Bernardi, Russo, Sezgek and Somaglia. The status is **complete** (✅): no published theorem is assumed.

**Proved**

- Every separable normed space X has γ(X) < 2, and γ(X) ≤ 16/9 if its completion contains c₀.
- Every super-reflexive Banach space X has γ(X) < 2. In infinite dimension γ(X) ≤ 2 − Δ(1/3)/20, where Δ is the modulus of any equivalent uniformly convex norm.
- The same bounds hold for the lattice constant γ*(X) of infinite-dimensional Banach spaces.
- γ*(C(K)) = 1 for every nonempty compact metrisable space K.
- No bound below 2 holds for all separable Banach spaces at once, because γ(ℓ_p) ≥ 2^(1−1/p).

**Theorems that the note cites**

- The partition theorem of Nash-Williams, the needed case of the Bessaga–Pełczyński theorem and James' distortion theorem for c₀ are proved.
- Enflo's renorming theorem is neither proved nor assumed. A bound on the depth of separated dyadic trees gives γ < 2 for super-reflexive spaces instead. Lean does not state that such a space has an equivalent uniformly convex norm.

**Not covered**

- The upper bound in γ(ℓ_p) = 2^(1−1/p), and the fact that ℓ_p is super-reflexive.
- The cited bound γ*(X) ≤ 2 for arbitrary infinite-dimensional Banach spaces, which no proof uses.

`IsSuperReflexive X` quantifies over Banach spaces in the universe of X.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/d6006f990381944f4e4dd45ec64c49e2a188b3a0/results/separable-packing-constant/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.SeparablePackingConstant` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
