## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/05ec1f8c99f2c6d6dfc943899ce4c7751e1ea636/results/erdos-renyi-singular-radii/PROOF.md) on the [Erdős–Rényi singular radii question](https://github.com/1337isnot1337/solved-conjectures/tree/05ec1f8c99f2c6d6dfc943899ce4c7751e1ea636/results/erdos-renyi-singular-radii):

- for every base above one, a series with coefficients 1/k and exponentially large gaps that has just one singular radius;
- the realization of the prescribed closed singular sets, with complex and with positive coefficients;
- the growth bound that forces every radius to be singular, and the construction below any bound tending to infinity.

The growth bound uses the Hadamard gap theorem, cited in the written proof. No version was found in Mathlib or the shared package, so the module proves it.

The goal of the [mission](https://github.com/1337isnot1337/solved-conjectures/blob/05ec1f8c99f2c6d6dfc943899ce4c7751e1ea636/integrations/prove2me/missions/erdos-renyi-singular-radii) follows. That was checked in a scratch file that is not committed, and the mission files are not changed.

The status is **complete** (✅). The comparisons with earlier literature in REVIEW.md are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/05ec1f8c99f2c6d6dfc943899ce4c7751e1ea636/results/erdos-renyi-singular-radii/FORMALIZATION.md).

## Checks

- `lake build Conjectures.ErdosRenyiSingularRadii` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosRenyiSingularRadii` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/` and public Lean code (a bounded search). The only Lean found was the mission goal files with a proof placeholder.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
