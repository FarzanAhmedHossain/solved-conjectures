## Summary

Formalizes the written result on the [values of polynomial removal thresholds](https://github.com/1337isnot1337/solved-conjectures/tree/2569993cc1fd6f414d585daaab2cb7ad18b481d7/results/polynomial-removal-thresholds-dense). The polynomial removal threshold δ_poly(H) is the minimum degree, as a fraction of the number of vertices, above which the removal lemma for H holds with polynomial bounds.

- **Lower bound.** Every finite graph H that is not bipartite has δ_poly(H) ≥ 1 − 2/χ_c(H), where χ_c is the circular chromatic number.
- **Structure.** Let 2 < p/q < 3. A graph on n vertices with minimum degree at least (1 − 2q/p + c)n maps to the circular clique K_(p/q) if all its subgraphs of bounded size do.
- **Density.** The values δ_poly(H) of 3-chromatic graphs H are dense in [0, 1/3], and infinitely many lie strictly between 1/5 and 1/3.
- **Odd cycles.** If H has no homomorphism to the cycle of length 2k+1, then δ_poly(H) > 1/(2k+1).

The status is **complete** (✅). No published theorem is assumed. The inequality δ_poly(H) ≤ δ_hom of Gishboliner, Jin and Sudakov, the multiplicativity theorem of Tardif for circular cliques, and Behrend's construction for weighted means are proved.

One unnumbered remark on blow-ups and some literature values quoted for comparison are not covered. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/2569993cc1fd6f414d585daaab2cb7ad18b481d7/results/polynomial-removal-thresholds-dense/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PolynomialRemovalThresholdsDense` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
