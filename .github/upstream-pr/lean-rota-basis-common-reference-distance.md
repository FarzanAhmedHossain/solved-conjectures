## Summary

Formalizes the written proofs on [Rota's basis conjecture near a common reference basis](https://github.com/1337isnot1337/solved-conjectures/tree/e22124f50a276c887faabe028554cca10e742047/results/rota-basis-common-reference-distance). The status is **complete** (✅) for the three theorems of that page, which are special cases of Rota's open conjecture. No published theorem is assumed.

**Proved**, for every matroid of finite rank n

- `exists_isTransversalDecomposition_of_distance_le`: n bases with total exchange distance at most n from one common base decompose into n transversal bases.
- `exists_isTransversalDecomposition_of_sparse`: the decomposition exists if every row has at most m replaced elements, every replaced element depends on at most D others, and D = 0 or (256m + 4)D ≤ n. A family of vector matroids with about n^(3/2) replaced elements satisfies these conditions.
- `exists_online_placement`: under similar conditions the first n − 1 rows can be placed so that every later base of every rank-preserving extension completes them.

**Also proved, because the theorems need them**

- Evans's completion theorem for Latin squares when every prescribed symbol is used once.
- A local lemma for random bijections, after Lu and Székely.

**Differences from the written proof**

- The first theorem does not use the Andersen–Hilton classification of partial Latin squares. An exchange along a cycle or path of rows replaces that step.

**Not covered**

- Rota's basis conjecture without these conditions, which remains open.
- The remark that the exceptional Latin-square pattern is the only obstruction. Lean proves that it is an obstruction.
- The comparisons with other papers.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e22124f50a276c887faabe028554cca10e742047/results/rota-basis-common-reference-distance/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.RotaCommonReferenceDistance` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
