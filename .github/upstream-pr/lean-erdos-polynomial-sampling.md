## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/902f50514d5b8e2218c1c9c83189f783fd7e4ec6/results/erdos-polynomial-sampling/PROOF.md) on [Erdős's question about sampling at the vertices of a regular polygon](https://github.com/1337isnot1337/solved-conjectures/tree/902f50514d5b8e2218c1c9c83189f783fd7e4ec6/results/erdos-polynomial-sampling):

- the value N sin(π/2N), attained exactly by regular configurations;
- the weighted minimum and the classification of its minimizers, with the stability inequality;
- the extensions to absolute and cyclic norms, and the power norms.

The goal of the [mission](https://github.com/1337isnot1337/solved-conjectures/blob/902f50514d5b8e2218c1c9c83189f783fd7e4ec6/integrations/prove2me/missions/erdos-polynomial-sampling) follows directly. That was checked in a scratch file that is not committed, and the mission files are not changed.

The status is **complete** (✅). The historical and literature remarks are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/902f50514d5b8e2218c1c9c83189f783fd7e4ec6/results/erdos-polynomial-sampling/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.ErdosPolynomialSampling` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosPolynomialSampling` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the statements adversarially against the written pages. It found a few side claims stated only in part, which are now proved. This is not independent human review.

The Lean gate ran one upstream commit earlier. `main` was then merged in; it added a separate module, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/` and public Lean code (a bounded search). The only Lean found was the mission goal files with a proof placeholder.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
