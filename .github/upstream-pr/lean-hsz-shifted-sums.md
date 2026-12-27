## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/d9911bdf44c503984f88842a6fcc0a7e4194c4e9/results/hsz-shifted-sums/PROOF.md) on the [Hà–Stokes–Zanello shifted-sum conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/d9911bdf44c503984f88842a6fcc0a7e4194c4e9/results/hsz-shifted-sums):

- Conjecture 3.1 fails in every socle degree from five on, even for two principal inputs;
- in degree four the conclusion holds for a principal second input;
- the unimodality and differentiability statements for the family.

The status is **partial** (🟡): the statement that five is the first failing degree for a principal second input takes Theorem 3.9 of the source (degrees at most three) as an explicit hypothesis. Everything else assumes no published theorem. The exhaustive degree-five search and the remark on matroid h-vectors are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/d9911bdf44c503984f88842a6fcc0a7e4194c4e9/results/hsz-shifted-sums/FORMALIZATION.md).

## Checks

- `lake build Conjectures.HszShiftedSums` succeeds with narrow imports.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.HszShiftedSums` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the audit page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages and arXiv:1006.0325v2. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search). No Lean proof of this result was found. The formal-conjectures submission cited on the audit page records Stanley's question, not these statements.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
