## Summary

Proves in Lean the [short proof](https://github.com/1337isnot1337/solved-conjectures/blob/a707354194c7f3296dfc6e92086d493e964336b5/results/erdos-symmetric-root-counts/PROOF.md) and the [sharp estimates](https://github.com/1337isnot1337/solved-conjectures/blob/a707354194c7f3296dfc6e92086d493e964336b5/results/erdos-symmetric-root-counts/SHARP.md) for [Erdős’s symmetric root count question](https://github.com/1337isnot1337/solved-conjectures/tree/a707354194c7f3296dfc6e92086d493e964336b5/results/erdos-symmetric-root-counts):

- the half bound from the combined count at every scale, and the counterexample when scales are skipped;
- the three orders of the supremum below, at and above density one, for the three endpoint conventions;
- the upper bounds at every degree and the matching examples with exact degree and simple roots.

The goals of the [combined-count mission](https://github.com/1337isnot1337/solved-conjectures/blob/a707354194c7f3296dfc6e92086d493e964336b5/integrations/prove2me/missions/erdos-combined-root-count) and the [peak-order mission](https://github.com/1337isnot1337/solved-conjectures/blob/a707354194c7f3296dfc6e92086d493e964336b5/integrations/prove2me/missions/erdos-polynomial-peak-order) follow directly. That was checked in a scratch file that is not committed, and the mission files are not changed.

The status is **complete** (✅). Some formulas used inside the proof above density one are proved only as one-sided bounds or not at all; Lean takes another route there. They are listed in [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/a707354194c7f3296dfc6e92086d493e964336b5/results/erdos-symmetric-root-counts/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.ErdosSymmetricRootCounts` succeeds with narrow imports. The largest part, `Super.lean`, peaks near 4.5 GB.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosSymmetricRootCounts` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the statements adversarially against every claim of the written pages. It found no false or vacuous statement. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, pull requests and issues, the research branch, `lean/`, `integrations/` and public Lean code (a bounded search). The only Lean found was the mission goal files with proof placeholders.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
