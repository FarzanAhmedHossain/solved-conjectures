## Summary

Formalizes the written proof on [the rigidity of complements of bounded-degree graphs](https://github.com/1337isnot1337/solved-conjectures/tree/4cdffb48dd05bf4e0edccf71f22f4dc9c9df1390/results/bounded-degree-complement-rigidity), Conjecture 1.7 of Haslegrave, Michaeli and Nixon. The status is **complete** (✅): no published theorem is assumed.

**Proved**

- If F has n vertices and maximum degree at most D(n) = o(n), then the complement of F is generically rigid in dimension (1−o(1))n, uniformly in F. This is Conjecture 1.7.
- The explicit bound of Theorem 1 behind it, in all three cases.
- The minimum degree condition of Krivelevich, Lew and Michaeli implies generic d-rigidity in every case that the note covers.
- A k-regular graph with k ≥ (3n−6)/4 is rigid in every dimension that its edge count allows, if the inequality is strict or n ≤ 17.
- All lemmas of the note, including the dimension bound for symmetric matrices supported on a graph and its sharpness.

**Not covered**

- The boundary cases that the note leaves open.
- The equivalence of rigidity and infinitesimal rigidity for generic frameworks (Asimow and Roth). `IsRigid` is infinitesimal rigidity of frameworks with algebraically independent coordinates.
- The finite check program and the comparisons with the literature.

**Different from the text**

- Derivations at a generic point replace tangent curves, and a greedy basis with the Cauchy–Binet formula replaces Edmonds' theorem on the base polytope.

The proof builds on the existing modules `CodegreeRigidity`, `RandomGraphRigidity` and `WangYangFussNarayanaMatrix`.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/4cdffb48dd05bf4e0edccf71f22f4dc9c9df1390/results/bounded-degree-complement-rigidity/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BoundedDegreeComplementRigidity` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
