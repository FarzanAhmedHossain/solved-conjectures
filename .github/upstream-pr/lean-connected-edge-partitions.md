## Summary

Proves in Lean the written results on [connected edge partitions](https://github.com/1337isnot1337/solved-conjectures/tree/484917aac24e9574f426a8bc759012a953047817/results/connected-edge-partitions). They disprove a conjecture of Jünger, Reinelt and Pulleyblank from 1985.

An s-partition of a graph divides its edges into connected pieces with s edges each, where one final piece may be smaller. The conjecture says that every 3-edge-connected graph has an s-partition for every positive integer s.

- For every s ≥ 53868 there is a simple 3-connected cubic graph with exactly 267s edges that has no s-partition. So the conjecture is false for all these s.
- The Ellingham–Horton graph with 54 vertices has no Hamiltonian cycle. The written proof cites or computes this fact. Here the Lean kernel checks it with decision trees, without `native_decide`.

The status is **complete** (✅). No published theorem is assumed. The remarks in Section 5 are not formalized, and nothing is said about 5 ≤ s < 53868. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/484917aac24e9574f426a8bc759012a953047817/results/connected-edge-partitions/FORMALIZATION.md).

## Difference from the written proof

The large blocks are built from ordinary ladders with one more vertex instead of Möbius ladders. The written proof allows any 3-connected cubic graph there.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ConnectedEdgePartitions` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
