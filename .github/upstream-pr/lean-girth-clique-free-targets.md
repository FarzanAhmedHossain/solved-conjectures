## Summary

Proves in Lean the written results on [girth and homomorphisms to graphs without an infinite clique](https://github.com/1337isnot1337/solved-conjectures/tree/00b7ba857d331badab3bd0bdb8813b8212f20abe/results/girth-clique-free-targets). They answer Problem 10.1 in the problem list of D. T. Soukup.

The problem asks whether for every non-bipartite graph H without an infinite clique and every l there is a graph of girth bigger than l with no homomorphism to H. This is true for l ≤ 5 and false for every l ≥ 6.

- One countable graph without an infinite clique receives a homomorphism from every graph of girth at least 7, of any cardinality.
- For every graph H without an infinite clique there is a graph of girth 6 with no homomorphism to H.
- Every graph of girth at least 13 has a homomorphism to Henson's countable universal triangle-free graph. Girth 12 is not enough for any triangle-free target.

The status is **complete** (✅). No published theorem is assumed. The theorem of Erdős and Hajnal on countable colourings of graphs without a four-cycle is proved here. The uniqueness of Henson's graph is not formalized and not used. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/00b7ba857d331badab3bd0bdb8813b8212f20abe/results/girth-clique-free-targets/FORMALIZATION.md).

## Difference from the written proof

The theorem for girth 6 is proved by recursion along common neighbourhoods of finite cliques instead of an ordinal rank. An ultrafilter argument replaces Ramsey's theorem.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.GirthCliqueFreeTargets` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
