## Summary

Proves in Lean the written result on [disjoint convex tilings](https://github.com/1337isnot1337/solved-conjectures/tree/9e6f0d99224973db24a0f7e117b6b82cda29e3b7/results/disjoint-convex-tilings). It answers Problem 6.2 of De Bernardi, Russo and Somaglia, and the second part of Klee's Question 3.4.

- No real Hilbert space, separable or not, is a union of two or more pairwise disjoint closed convex sets with nonempty interior. The sets may be unbounded.
- The same holds in every weakly compactly generated Banach space, for example in reflexive spaces, separable spaces and c₀(Γ).
- In every tiling of such a space by convex bodies, the points with a neighborhood that meets only finitely many tiles are dense in the union of the boundaries. The points where exactly two tiles meet along a hyperplane are dense as well.
- Such a space of dimension at least two has no tiling by rotund bodies.
- A Chebyshev set in a Hilbert space whose points are all isolated is a single point.
- In ℓ₁(Γ) with |Γ|^ℵ₀ = |Γ| these conclusions fail. This includes Klee's tiling by disjoint unit balls.

The status is **complete** (✅). No published theorem is assumed. The written proof uses the factorization theorem of Davis, Figiel, Johnson and Pełczyński and differentiability on reflexive spaces. The Lean proof uses a separable reduction and Baire's theorem in their place.

Remark 1 also cites a tiling of ℓ₁(Γ) by locally uniformly rotund bodies. Lean has rotund bodies there, which is enough for the conclusion. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/9e6f0d99224973db24a0f7e117b6b82cda29e3b7/results/disjoint-convex-tilings/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.DisjointConvexTilings` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
