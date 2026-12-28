## Summary

Proves in Lean the written results on [Żak's self-embedding conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/4b9b63f61405c8d105e648a21870af0633eaa3b6/results/zak-self-embedding). The conjecture says that a graph F of order n with e(F) + Δ(F) ≤ 2n − 7 embeds in its complement.

- Two disjoint copies of K₄ with three isolated vertices, and three copies of K₄ with two isolated vertices, satisfy the bound with equality and do not embed.
- Among graphs satisfying the bound whose components are complete, these are the only exceptions.
- The same holds among graphs of order at most 14 or maximum degree at most 3. Eleven is the smallest order of a counterexample.

The status is **complete** (✅) for the written theorems, with no published theorem assumed. The large-order form of the conjecture is a separate result and is not part of this module. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/4b9b63f61405c8d105e648a21870af0633eaa3b6/results/zak-self-embedding/FORMALIZATION.md).

## Finite search and build time

The written classification uses a C++ program. The Lean proof uses its own checker, whose soundness is proved, and evaluates it with `decide +kernel` in 24 certificate modules. `native_decide` is not used. Each certificate module takes between 14 and 66 seconds here, about 15 minutes in total one after the other, so a full build and kernel replay take correspondingly longer.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ZakSelfEmbedding` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
