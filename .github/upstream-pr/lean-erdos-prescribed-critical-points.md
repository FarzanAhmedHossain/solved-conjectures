## Summary

Proves in Lean Sections 1–5 of the [written proof](https://github.com/1337isnot1337/solved-conjectures/blob/4761f2323673402b59b6c1ce48c2470203b71cbf/results/erdos-prescribed-critical-points/PROOF.md) for [Erdős's prescribed critical point problem](https://github.com/1337isnot1337/solved-conjectures/tree/4761f2323673402b59b6c1ce48c2470203b71cbf/results/erdos-prescribed-critical-points).

For every $`n\ge1`$ and every list of $`n`$ points of the closed unit disk:

- `exists_polynomial_roots_le_sqrt_three`: there is a polynomial of degree $`n+1`$ with derivative $`\prod_i(X-x_i)`$ whose roots all have modulus at most $`\sqrt3`$, strictly less unless the list is a pair $`a,-a`$ on the unit circle.
- `exists_root_norm_ge_sqrt_three` and `exists_strict_iff`: the exceptional pair really is exceptional.
- `sharp_uniform_radius`: $`\sqrt3`$ is the least uniform radius. It has the same statement as the goal of the [sharp radius mission](https://github.com/1337isnot1337/solved-conjectures/blob/4761f2323673402b59b6c1ce48c2470203b71cbf/integrations/prove2me/missions/erdos-critical-points-sharp-radius). The mission files are not changed.

**What is not covered:** the large-degree appendix, and the side remarks of Section 1. I have marked the status **partial** (🟡) for that reason; the question itself is answered in full, so you may prefer a different marker. Rouché's theorem in the written proof is replaced by a maximum modulus argument; see [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/4761f2323673402b59b6c1ce48c2470203b71cbf/results/erdos-prescribed-critical-points/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.ErdosPrescribedCriticalPoints` succeeds under the default lakefile (`-M4500`), about 1,400 lines, with narrow imports.
- The four audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosPrescribedCriticalPoints` with those theorems required, passes: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing and review pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests and the math check on the changed pages pass locally.
- An agent reviewed the statements adversarially against the written page, without building. It found them faithful and non-vacuous, with wording fixes that are applied. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, the open pull requests, the research branch, `lean/`, `integrations/`, GitHub issues and public Lean projects. The only Lean found was the mission goal file with a proof placeholder.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
