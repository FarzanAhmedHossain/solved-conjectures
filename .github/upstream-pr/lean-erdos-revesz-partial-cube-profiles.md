## Summary

Formalizes the written proof on [partially covered cubes of a transient random walk](https://github.com/1337isnot1337/solved-conjectures/tree/194f9f032ecb83b7cbfa4430e96ec8817049d2de/results/erdos-revesz-partial-cube-profiles), which answers the transient versions of two parts of Question 18 of Erdős and Révész (1987). The status is **complete** (✅): no published theorem is assumed.

**Proved**, for simple random walk in every dimension d ≥ 3

- Theorem 1: almost surely, the limits of the visit statistics at scale (log n)^(1/(d−2)), over all centres and all time intervals within a budget b, are exactly those of the densities h² with (1/2d)∫|∇h|² ≤ 1 and ∫h² ≤ b.
- The local visit counts have the law of random interlacements at level h², in spatial averages.
- Theorem 2: the largest cube of which a fraction p is visited has radius asymptotic to ρ(p, b)(log n)^(1/(d−2)), its centres lie at distance n^(1/2+o(1)), and its limiting visit profile is unique. This holds almost surely for all p and b at once.
- A finite budget attains the unrestricted constant exactly when d ≥ 5.
- The number of centres at smaller radii, except in the critical case that the written result leaves open.
- The probability that a fixed cube is partially covered, and the profile given that event.
- The goal statement in `integrations/prove2me/missions/erdos-revesz-partial-cube-profiles`, with its definitions copied into `Mission.lean`.

**Differences from the text**

- Estimates (2) to (6) are steps of the written proof and are not listed as separate theorems. The Lean route uses nonnegative supermartingales with a maximal inequality for part of them.
- The goal file's uniform law on the steps has a new name in the pinned Mathlib, and its assumption d ≥ 3 is not needed in the definition of the walk.

**Not covered**

- The comparison with earlier literature.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/194f9f032ecb83b7cbfa4430e96ec8817049d2de/results/erdos-revesz-partial-cube-profiles/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PartialCubeProfiles` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
