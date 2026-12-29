## Summary

Formalizes the written proof of [the conjecture of Krivelevich, Lew and Michaeli on the rigidity of random graphs](https://github.com/1337isnot1337/solved-conjectures/tree/2b3bafba0e268625b3ec5e5b7b18a91c1f9caa33/results/random-graph-rigidity). The status is **complete** (✅): no published theorem is assumed.

**Proved**

- **Main theorem.** If np/log n → ∞ and ε > 0 is fixed, then with probability tending to 1 the random graph G(n,p) is d-rigid for all d ≤ (1−ε)(1−√(1−p))n. Constant p and p → 0 are both covered, and there is also a form with an error term o(1).
- **Global rigidity.** The same range holds for global d-rigidity.
- **Sharpness.** With probability tending to 1, G(n,p) is not infinitesimally d-rigid for any d < n that is at least (1+ε)(1−√(1−p))n.
- Every numbered statement of the written proof.

**Different from the text**

- A finite variance argument with independent copies replaces the Aldous–Hoover theorem.
- The proof of the main theorem uses independent binomial rounds instead of a sequence of uniformly random pairs.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/2b3bafba0e268625b3ec5e5b7b18a91c1f9caa33/results/random-graph-rigidity/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.RandomGraphRigidity` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
