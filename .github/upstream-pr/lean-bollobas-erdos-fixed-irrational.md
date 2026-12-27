## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/959fdb584d36ef9177dc9d3af9209e2e5fd54e5d/results/bollobas-erdos-fixed-irrational/PROOF.md) on [Bollobás–Erdős on a fixed irrational parameter](https://github.com/1337isnot1337/solved-conjectures/tree/959fdb584d36ef9177dc9d3af9209e2e5fd54e5d/results/bollobas-erdos-fixed-irrational):

- linear deviations of the common neighbor counts in both directions, infinitely often, for every fixed irrational parameter and interior density;
- the failure of the proposed short path bound at small positive slack;
- quasirandomness, the construction with parameters varying with order, and the failure of the two printed uniform estimates.

The status is **complete** (✅) for the written results. The historical attributions and the deductions from earlier approximation theorems described on the review page are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/959fdb584d36ef9177dc9d3af9209e2e5fd54e5d/results/bollobas-erdos-fixed-irrational/FORMALIZATION.md). No published theorem is assumed.

The theorem `codegree_deviations_and_short_paths` matches the goal of the [mission](https://github.com/1337isnot1337/solved-conjectures/blob/959fdb584d36ef9177dc9d3af9209e2e5fd54e5d/integrations/prove2me/missions/bollobas-erdos-fixed-irrational), checked in a scratch file that is not committed. The mission files are not changed.

## Checks

- `lake build Conjectures.BollobasErdosFixedIrrational` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BollobasErdosFixedIrrational` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions, quantifier order and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/` and public Lean code (a bounded search). The only Lean found for this result was the mission goal and definitions.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
