## Summary

Proves in Lean the written result on [expanded trees with shared minimum-degree neighbors](https://github.com/1337isnot1337/solved-conjectures/tree/9d6a794c4033e0239d0645d46b3746db6be9f25f/results/hou-wang-shared-neighbors). It answers Problem 4.1(b) of Hou and Wang for odd minimum degree.

Take a tree whose smaller color class A has odd minimum degree k ≥ 3, and suppose that two vertices of degree k in A have a common neighbor. The expansion adds r − 2 new vertices to every edge.

- For every fixed r ≥ 4 and all large n, the exact largest size of an r-uniform family on n points without this expansion.
- The largest families are exactly the copies of one of two explicit constructions. The theorem says which one wins, and it covers the tie.
- The threshold in n is existential, as in the written theorem.

The status is **complete** (✅). No published theorem is assumed. The results that the written proof cites, such as stability and the bound on edges of graphs with bounded degree and matching number, are proved in the submodules or replaced by direct arguments. The proof reuses the Tutte–Berge theorem from the general position module.

The pair counting lemma is proved with a slightly different definition of a rich pair, equivalent up to constants. The page explains this. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/9d6a794c4033e0239d0645d46b3746db6be9f25f/results/hou-wang-shared-neighbors/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.HouWangSharedNeighbors` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
