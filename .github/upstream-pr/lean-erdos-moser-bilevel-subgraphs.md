## Summary

Proves in Lean, in part, the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/eec260873981d0dba559885448dcba021338c952/results/erdos-moser-bilevel-subgraphs/PROOF.md) on [Erdős–Moser bilevel subgraphs](https://github.com/1337isnot1337/solved-conjectures/tree/eec260873981d0dba559885448dcba021338c952/results/erdos-moser-bilevel-subgraphs):

- Theorem 1, the two-sided bounds, and their deficit form with the statement of the [mission goal](https://github.com/1337isnot1337/solved-conjectures/blob/eec260873981d0dba559885448dcba021338c952/integrations/prove2me/missions/erdos-moser-bilevel-subgraphs);
- Theorem 2, the stability statement;
- Theorem 3, the fixed-density limit;
- for Theorem 4, the construction as computable functions, its update count and its guarantees.

The status is **partial** (🟡). Not formalized: the polynomial running time and bit complexity, the computable cut to a requested size (only existence is proved), and the preprocessing and fallback branches as parts of the algorithm. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/eec260873981d0dba559885448dcba021338c952/results/erdos-moser-bilevel-subgraphs/FORMALIZATION.md). No published theorem is assumed. The mission files are not changed.

## Checks

- `lake build Conjectures.ErdosMoserBilevelSubgraphs` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosMoserBilevelSubgraphs` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search). The only Lean found for this result was the mission goal and definitions.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
