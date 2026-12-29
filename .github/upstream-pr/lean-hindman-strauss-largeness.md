## Summary

Proves in Lean the two written results on [matrix preimages of large sets](https://github.com/1337isnot1337/solved-conjectures/tree/dae14876493e2643a76eff6c36cb7ef25e1b6ddd/results/hindman-strauss-largeness). They answer the rank problem and Question 4.11 of Hindman and Strauss. For a finite rational matrix A and a set C of positive integers, let S_A(C) be the set of vectors of positive integers that A maps to vectors with all entries in C.

- **D-sets and quasi-central sets.** These are equivalent: A is image partition regular; S_A(C) is a D-set for every D-set C; S_A(C) is quasi-central for every quasi-central C. There is no condition on the rank.
- **Strongly central sets.** S_A(C) is strongly central for every strongly central C exactly when all entries of A are nonnegative and its distinct rows are linearly independent over the rationals.
- **Schur pairs.** For a quasi-central set C, the pairs (x, y) with x, y and x + y in C form a quasi-central set. The same holds for D-sets, and it fails for strongly central sets.

The status is **complete** (✅). No published theorem is assumed. The density Hales–Jewett theorem comes from an earlier Lean development in this repository. The first theorem does not pass to first entries matrices as the written proof does. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/dae14876493e2643a76eff6c36cb7ef25e1b6ddd/results/hindman-strauss-largeness/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.HindmanStraussLargeness` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
