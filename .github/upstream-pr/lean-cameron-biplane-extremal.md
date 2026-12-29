## Summary

Proves in Lean the written result on [Cameron's extremal problem related to biplanes](https://github.com/1337isnot1337/solved-conjectures/tree/1849521c106f09e5689a76e99da03b2abec47f0f/results/cameron-biplane-extremal). Consider sets of blocks on n points such that any two blocks meet in at most λ points and any two points lie together in at least λ blocks.

- **Theorem.** For every fixed λ ≥ 2 the least number of blocks is (1 + o(1))n. For λ = 2 this answers Problem BCC17.4 of Gutin and Cameron. The same holds when repeated blocks are allowed.
- **Lower bound.** For n ≥ 2 at least n blocks are needed. Equality holds exactly when there is a symmetric design with parameter λ on n points, that is, a biplane for λ = 2.
- **Explicit form.** For large primes r ≡ 1 (mod λ) and N = (r⁴ − 1)/λ points, at most N + C N^(39/40) blocks suffice.

The status is **complete** (✅). No published theorem is assumed. The proof needs primes in intervals (x, (1+ε)x] in a residue class. The written proof takes these from the prime number theorem for arithmetic progressions, and here they come from a Wiener–Ikehara argument proved in the module. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1849521c106f09e5689a76e99da03b2abec47f0f/results/cameron-biplane-extremal/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.CameronBiplaneExtremal` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
