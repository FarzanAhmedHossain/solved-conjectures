## Summary

Proves in Lean the written result on [uniformly positive entropy and mixing of higher order](https://github.com/1337isnot1337/solved-conjectures/tree/b2615fc559a1b0dca844dd836eac0d050a604be5/results/upe-higher-mixing). It answers Problem 7.4 of Zhang and Zhou in the negative.

- **Theorem.** For every k ≥ 2 there is a minimal subshift on the letters 0, …, k in which every k-tuple of points is an IE-tuple. It therefore has uniformly positive entropy of order k. For infinitely many a, the letters 0, 1, …, k never stand at places p, p + a, …, p + ka. The cylinders [0], …, [k] do not have positive independence density, and the subshift does not have uniformly positive entropy of order k + 1.
- **Problem 7.4.** For k = 2 the example shows that a minimal system with uniformly positive entropy need not be mixing of the threefold kind asked for.
- For every k ≥ 2 some minimal homeomorphism of a compact metrizable space has uniformly positive entropy of order r exactly for 1 ≤ r ≤ k.

The status is **complete** (✅). No published theorem is assumed. The written proof uses a theorem of Kerr and Li to pass from independence to entropy. The Lean proof needs only its elementary direction, which it proves. The side remark that the example is topologically mixing is not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/b2615fc559a1b0dca844dd836eac0d050a604be5/results/upe-higher-mixing/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.UpeHigherMixing` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
