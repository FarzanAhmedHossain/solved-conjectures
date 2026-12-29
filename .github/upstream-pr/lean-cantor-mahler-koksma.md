## Summary

Proves in Lean the written result on [unequal approximation exponents on the middle-third Cantor set](https://github.com/1337isnot1337/solved-conjectures/tree/c5c51434c537a948089a52eea11c28fb52d12802/results/cantor-mahler-koksma). It answers the existence question in Bugeaud's Problem 10.38. Here w_n measures approximation of zero by values of integer polynomials of degree at most n, and w_n* measures approximation by real algebraic numbers of degree at most n.

- **Cantor set.** On a set of transcendental numbers of Hausdorff dimension at least log 2/(1224 log 3), w₁ = w₁* = 100, w₂* = 101 and w₂ = 101.5. Every difference w₂ − w₂* in [0, 1) occurs on a set of positive dimension.
- **Finitely many degrees.** For a general digit set, the exponents of exact degree k can be prescribed as V_k and V_k + Δ_k for all k ≤ D, above the written threshold and with the written lower bound for the dimension.
- **All degrees.** The same holds in all degrees at once, on a set of Hausdorff dimension zero and full packing dimension. In the example, w_k* = 30000k³ and w_k = 30000k³ + 3(k − 1)/(2k).

The status is **complete** (✅). No published theorem is assumed. The numbered estimates inside the written proofs are formalized only where the Lean proof uses them, sometimes in another form. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/c5c51434c537a948089a52eea11c28fb52d12802/results/cantor-mahler-koksma/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.CantorMahlerKoksma` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
