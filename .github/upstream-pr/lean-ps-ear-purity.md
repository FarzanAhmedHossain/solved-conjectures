## Summary

Proves in Lean the written results on [PS ear decompositions](https://github.com/1337isnot1337/solved-conjectures/tree/0372e611c6aea7a8d7f17f81f3a17041e1298e33/results/ps-ear-purity). Klee and Nugent conjectured that the h-vector of every PS ear-decomposable complex is a pure O-sequence. This is false.

- In every dimension from five on there is a counterexample with two added balls. In dimension five it has ten vertices and h-vector (1, 4, 9, 11, 10, 6, 3).
- A second family in every dimension from six on has h₁ = 3.
- With at most one added ball, or if the boundaries of all balls lie in the first sphere, the h-vector is a pure O-sequence.
- The same holds for complexes of dimension d − 1 with at most d + 2 vertices. Those with exactly d + 2 vertices are matroid complexes whose dual has rank two.
- With exactly two added balls, a counterexample has dimension at least five and at least ten vertices. Both bounds are attained.

The status is **complete** (✅). No published theorem is assumed. Finite checks are evaluated by the kernel, without `native_decide`.

The Python programs are not formalized. Stanley's conjecture on matroids is not addressed. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/0372e611c6aea7a8d7f17f81f3a17041e1298e33/results/ps-ear-purity/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PsEarPurity` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
