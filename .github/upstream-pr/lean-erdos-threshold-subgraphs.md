## Summary

Proves in Lean the theorems of the [written proof](https://github.com/1337isnot1337/solved-conjectures/blob/9bc1f00c442d6cda1da537e1134badbf03a6ac49/results/erdos-threshold-subgraphs/PROOF.md) for [Erdős–Gyárfás–Ordman–Zalcstein on threshold subgraphs](https://github.com/1337isnot1337/solved-conjectures/tree/9bc1f00c442d6cda1da537e1134badbf03a6ac49/results/erdos-threshold-subgraphs), Sections 1–5:

- every graph with more than $`n^2/4`$ edges has a threshold subgraph with more than $`2n/3`$ edges, with the sharp leading constant and the $`n/2`$ value at the Mantel endpoint;
- the finite degree and book inequality, the extremal examples and the equality cases.

`sharp_threshold_bound` and `degree_book_bound` have the same statements as the goals of the [threshold subgraphs mission](https://github.com/1337isnot1337/solved-conjectures/blob/9bc1f00c442d6cda1da537e1134badbf03a6ac49/integrations/prove2me/missions/erdos-threshold-subgraphs-above-mantel). The mission files are not changed.

The status is **complete** (✅). Attributions, the literature comparison and illustrative numerical remarks are not formalized; see [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/9bc1f00c442d6cda1da537e1134badbf03a6ac49/results/erdos-threshold-subgraphs/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.ErdosThresholdSubgraphs` succeeds under the default lakefile (`-M4500`), about 1,400 lines, with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosThresholdSubgraphs` with the headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay. `main` then gained one commit; the branch was updated to it, and the README, Markdown and site checks were rerun, but the Lean gate was not.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing and review pages, the verification guide and `HISTORY.md` are updated. The math check on the changed pages passes locally.
- An agent reviewed the statements adversarially against every claim of the written pages, without rebuilding. It found no false or vacuous theorem and three small missing statements, which were then added. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, open pull requests and issues, the research branch, `lean/`, `integrations/` and public Lean code. The only Lean found was the mission goal files with proof placeholders.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
