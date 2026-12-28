## Summary

Proves in Lean the written results on [images in dense sets and J-sets](https://github.com/1337isnot1337/solved-conjectures/tree/be4dfeab722bcb8bc54c3aa6d34019a19289fdd7/results/hindman-strauss-density-j). They answer Question 5.7 of Hindman and Strauss.

Condition (h) for a finite rational matrix A says that A is image partition regular over the positive integers and that Az = **1** for some integer vector z.

- Condition (h) holds exactly if every set of positive upper Banach density has a preimage of positive upper Banach density. It is also equivalent to the statement that every such preimage is nonempty.
- For J-sets neither statement follows. A matrix with twelve rows and four columns satisfies (h), and its preimage of one J-set is empty.
- The results of the note on translates: the case of piecewise syndetic sets, both sign conventions, and a counterexample of rank two for one of them.

The status is **complete** (✅). No published theorem is assumed. The development contains a proof of the density Hales–Jewett theorem for every finite alphabet, and of the theorem on D-sets that the note cites.

Comments on the wording of the published source are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/be4dfeab722bcb8bc54c3aa6d34019a19289fdd7/results/hindman-strauss-density-j/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.HindmanStraussDensityJ` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
