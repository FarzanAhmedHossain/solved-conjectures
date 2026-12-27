## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/8d2a243dc64c4cbb06a81c184169981ae2215c77/results/erdos-kleitman-maximal-unions/PROOF.md) on [Erdős–Kleitman maximal unions](https://github.com/1337isnot1337/solved-conjectures/tree/8d2a243dc64c4cbb06a81c184169981ae2215c77/results/erdos-kleitman-maximal-unions):

- for two colours, the base-two logarithm of the number of maximal unions is asymptotic to half the central binomial coefficient;
- for three or more colours, the lower coefficient is at least (log₂ 3)/3;
- the exact counting polynomial and the correctness of the transform sweeps that evaluate it.

The status is **complete** (✅) for the written results. The entry stays under partial results: the matching asymptotic for three or more colours remains open. The running time of the evaluation, the enumeration by sorted bit strings and some remarks on the review page are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/8d2a243dc64c4cbb06a81c184169981ae2215c77/results/erdos-kleitman-maximal-unions/FORMALIZATION.md). No published theorem is assumed.

The two-colour theorem implies the goal expression of the [mission](https://github.com/1337isnot1337/solved-conjectures/blob/8d2a243dc64c4cbb06a81c184169981ae2215c77/integrations/prove2me/missions/erdos-kleitman-maximal-unions), checked in a scratch file that is not committed. The mission files are not changed.

## Checks

- `lake build Conjectures.ErdosKleitmanMaximalUnions` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosKleitmanMaximalUnions` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search). The only Lean found for this result was the mission goal and definitions.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
