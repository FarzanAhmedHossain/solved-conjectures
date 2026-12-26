## Summary

Proves in Lean one component of [Ackelsberg–Richter's Freiman theorem for density](https://github.com/1337isnot1337/solved-conjectures/tree/dd7854b48389974aea2bf4eccc778153098b72b1/results/ackelsberg-richter-density-freiman): the common-radius obstruction. The entry had no Lean work before. The status is **partial**.

- `bohrT_lowerDensity_ge`: every integer translate of a Bohr set of rank $`s`$ and common radius $`\rho\ge1/q`$ has lower density at least $`q^{-s}`$.
- `translate_common_radius_log_dimension`: for $`C\ge1`$ and $`p\gt\max(2C,4)`$, the sets $`A_Q=\{Qm: m\equiv0,1\bmod p\}`$ have density $`2/(pQ)`$, and $`A_Q+A_Q`$ has density $`3/(pQ)`$. A rank $`s`$ Bohr set of common radius containing a translate-compatible copy of $`A_Q`$ with lower density at most $`C\cdot2/(pQ)`$ satisfies $`pQ\le2C(2p+1)^s`$.
- `translate_common_radius_log_dimension_log`: the logarithmic form $`s\ge\log(1/(C\alpha))/\log(2p+1)`$ with $`\alpha=2/(pQ)`$.
- `centered_common_radius_log_dimension_log`: the centered version at doubling one.

**What is not covered:** the positive direction of the written result (separate widths, the common-radius upper bound, and the threshold statement for translates) needs the Green–Ruzsa theorem, Minkowski's second theorem and the integer Kneser theorem. None is formalized or assumed. The page's remark that the obstruction also holds for strict inequalities is not covered either, since the Lean conditions are non-strict. See the new page [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/dd7854b48389974aea2bf4eccc778153098b72b1/results/ackelsberg-richter-density-freiman/FORMALIZATION.md).

**Proof:** a pigeonhole argument over the $`q^s`$ boxes of the torus, then a density count for the translate and the explicit densities of $`A_Q`$ and $`A_Q+A_Q`$. The module imports only Mathlib.

## Checks

- `lake build Conjectures.AckelsbergRichterBohr` succeeds under the default lakefile (`-M4500`), about 1100 lines. The imports are narrow, not `import Mathlib`.
- The four audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.AckelsbergRichterBohr` with the four theorems required, passes: strict source, every owned declaration, and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list.
- The README entry keeps its rank (121) and changes from ⬜ to 🟡, with the Lean count line updated. `CONTENTS.md`, `docs/lean-status.md`, `docs/lean-status-written.md`, the landing page, the verification guide and `HISTORY.md` are updated. The README ranking check, the Markdown checks, the site build and site check, and the math check on the changed pages pass locally.
- An agent reviewed the formalization adversarially against the written proof. It found the definitions and statements faithful and the hypotheses satisfiable, and suggested three wording fixes that are applied. This is not independent human review.

## Search for existing Lean

Before starting and again before submitting I checked upstream `main`, the open pull requests, `integrations/mission-proofs` and `integrations/prove2me`. The Prove2Me mission for this entry targets only the positive `separate_widths` direction, which this change does not touch. No Lean file or open pull request covers the obstruction.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
