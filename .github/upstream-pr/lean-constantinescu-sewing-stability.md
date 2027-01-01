## Summary

Formalizes the written negative answer to [Constantinescu's question on hyperbolic sewings](https://github.com/1337isnot1337/solved-conjectures/tree/cfbf5d2e8eec79db50402f7f6e98a04a2f58ffa8/results/constantinescu-sewing-stability), Problem 6.63 in the list of Hayman and Lingham. The status is **complete** (✅): no published theorem is assumed.

**Proved**

- For every sewing function α, every positive continuous ε and every ρ in (1, ∞], there is a sewing function β with |β − α| < ε whose surface is conformally the annulus 1 < |z| < ρ.
- β is real analytic with positive derivative outside a locally finite set, and its conformal structure is unique.
- No hyperbolic sewing function is stable, and no parabolic one is.
- The Riemann mapping and boundary extension facts that are needed, which Mathlib does not have.

**Differences from the text**

- Harmonic measure is expressed through the boundary values of the map onto the upper half-plane, and its monotonicity comes from the Schwarz lemma at the boundary.
- The strip has another parametrization, and the grid intervals need not be symmetric.

**Not covered**

- The background classification of all sewings as annuli with a hyperbolic or parabolic end. It is not used.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/cfbf5d2e8eec79db50402f7f6e98a04a2f58ffa8/results/constantinescu-sewing-stability/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ConstantinescuSewing` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
