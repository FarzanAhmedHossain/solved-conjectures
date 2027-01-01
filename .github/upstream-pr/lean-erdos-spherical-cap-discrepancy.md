## Summary

Formalizes the written proof on [cap discrepancy under a distance product bound](https://github.com/1337isnot1337/solved-conjectures/tree/0859941ed21028ecac46f8757f553808eddf0ecb/results/erdos-spherical-cap-discrepancy), which answers two questions of Erdős. The status is **complete** (✅): no published theorem is assumed.

**Proved**

- The largest cap discrepancy is (3bn²/2)^(1/3) + O(√n), uniformly for 0 ≤ b ≤ B. For b > 0 the same holds with distinct points.
- The asymptotic form when b = o(n) and b√n → ∞, and the case of a fixed ratio R > 1.
- Every tuple with the minimum product has discrepancy O(√n).
- The statement of the prove2me formalization goal, with its own definitions.

**Differences from the text**

- The construction proves the lower bound in (26) for one choice of phases. The theorem uses only this.

**Not covered**

- Wagner's earlier bounds are quoted in the written proof but not used, so they are not formalized.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/0859941ed21028ecac46f8757f553808eddf0ecb/results/erdos-spherical-cap-discrepancy/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.SphericalCapDiscrepancy` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
