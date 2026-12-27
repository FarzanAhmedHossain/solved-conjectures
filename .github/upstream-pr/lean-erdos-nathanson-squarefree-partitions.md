## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/5c07e1ccf8d5443f6777a7039201de3d93dbcb66/results/erdos-nathanson-squarefree-partitions/PROOF.md) on [Erdős–Nathanson's question about squarefree partitions](https://github.com/1337isnot1337/solved-conjectures/tree/5c07e1ccf8d5443f6777a7039201de3d93dbcb66/results/erdos-nathanson-squarefree-partitions):

- the positive squarefree integers split into an oscillating basis and an oscillating nonbasis of order two;
- the general criterion behind it, for a set whose representation counts grow fast enough.

The goal of the [mission](https://github.com/1337isnot1337/solved-conjectures/blob/5c07e1ccf8d5443f6777a7039201de3d93dbcb66/integrations/prove2me/missions/erdos-nathanson-squarefree-partitions) follows directly. That was checked in a scratch file that is not committed, and the mission files are not changed.

The status is **complete** (✅). The review page's second argument for the basis alone and results cited only for context are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/5c07e1ccf8d5443f6777a7039201de3d93dbcb66/results/erdos-nathanson-squarefree-partitions/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.ErdosNathansonSquarefreePartitions` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosNathansonSquarefreePartitions` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran one upstream commit earlier. `main` was then merged in; it added a separate module, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/` and public Lean code (a bounded search). The only Lean found was the mission goal files with a proof placeholder.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
