## Summary

Formalizes the written proof of [the star-colored clique conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/b02b7d4038a69a92620c19cf5eb05fd36ccee1e1/results/ordered-star-cliques) of Chen, Liu, Qi and Yang. The status is **complete** (✅): no published theorem is assumed.

**Proved**, for s graphs on n common vertices and s ≥ q, where t(n,q) is the number of edges of the Turán graph

- If there is no clique on q+1 vertices whose edges can be colored by exactly q of the graphs so that each color forms a star, the graphs have at most s·t(n,q) edges in total. The bound is attained for every n. This includes Conjecture 7.1.
- Equality holds only if all graphs are one and the same Turán graph. Both statements hold under the weaker condition that only an ordered pattern is forbidden.
- Systems close to the maximum are close to an explicit list of models, with more models when s = q.
- The exact maximum, and all systems that attain it, for the triple systems of Construction 2 with a fixed matching bound at sufficiently large orders.

**Not covered**

- Explicit values of the large-order thresholds, which the note does not give either, and the comparisons with bounds in the literature.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/b02b7d4038a69a92620c19cf5eb05fd36ccee1e1/results/ordered-star-cliques/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.OrderedStarCliques` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
