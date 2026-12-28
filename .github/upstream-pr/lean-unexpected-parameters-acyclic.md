## Summary

Proves in Lean the written results on [unexpected systems of parameters](https://github.com/1337isnot1337/solved-conjectures/tree/3e2a54a4974f0be5f0978059c18e26cdff317455/results/unexpected-parameters-acyclic). They answer Holleben's Question 7.2.

- For every d ≥ 2 there is one simplicial complex of dimension d that works over every field. It is a ball and a cone, it is collapsible, and it has an unexpected system of parameters. Two explicit families are given.
- Let Γ be acyclic and Cohen–Macaulay of dimension d ≥ 6. Then the barycentric subdivision of Γ has such a system, given by the sums of the vertices of each colour. For d = 5 this holds if every face of dimension 4 lies in at most three facets.
- Acyclic complexes of dimension 0 or 1 have no such system.

The status is **complete** (✅): Theorems 1, 2 and 3 are proved, and no published theorem is assumed. The Cohen–Macaulay property is the definition of the source paper by the homology of links. The reduced homology, the barycentric subdivision with its homeomorphism, and the homeomorphisms with balls are built in the module.

Not formalized: the remark that every triangulated ball of dimension 5 satisfies the condition above, the general form of Lemma 7 with its weak Lefschetz consequence, and the finite computations of `check.py`. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/3e2a54a4974f0be5f0978059c18e26cdff317455/results/unexpected-parameters-acyclic/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.UnexpectedParametersAcyclic` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
