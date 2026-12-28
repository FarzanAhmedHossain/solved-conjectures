## Summary

Proves in Lean the written results on [circuit systems of matroids](https://github.com/1337isnot1337/solved-conjectures/tree/a29c66d6852b4a3d679f31b982cab88f4639db48/results/circuit-systems-unique-union). They settle Conjectures 7.4 and 7.5 of Dochtermann, Huang, Mawhinney, Oh and Xu.

The unique union of some sets consists of the elements that lie in exactly one of them. A matroid of corank g has a circuit system if it has g circuits such that every nonempty subfamily has a dependent unique union.

- Conjecture 7.4: every circuit is the unique union of exactly one subfamily.
- Conjecture 7.5: if the unique union of the whole system is a circuit, the elements in at least three members form an independent set. In fact there are no such elements.
- In that case the matroid is cographic up to coloops, and the members are the edge sets at the vertices of a graph.
- Question 7.6: a connected example shows that two subfamilies can have the same unique union.

The status is **complete** (✅). No published theorem is assumed. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/a29c66d6852b4a3d679f31b982cab88f4639db48/results/circuit-systems-unique-union/FORMALIZATION.md).

## Difference from the written proof

The written proof uses six facts from the paper of Corry and coauthors. The Lean proof assumes none of them. It replaces the argument with contractions and connected components by a minimal choice of an index and a count of nullities.

## Checks

- The module compiles with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.CircuitSystemsUniqueUnion` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
