## Summary

Partial Lean formalization of [Martins’s sharp counting question for minimal covering systems](results/erdos-1188-covering-systems/), README rank 122. Its README emoji changes from ⬜ to 🟡.

**Definitions**
- A system `Sys x` assigns at most one residue class to each modulus in $`[2,x]`$, so moduli are distinct by construction.
- Covering means every integer is covered. Minimal means every class has a private integer. `isMinimal_iff_deletion` shows this equals deletion-minimality.
- `F x` counts minimal covering systems, and `k x` is their maximal number of classes.

**Unconditional:** `Erdos1188CoveringSystems.lower_bound` says that for every $`\varepsilon\gt0`$ and all large $`x`$,
- $`k(x)\ge(1-\log2-\varepsilon)x`$, and
- $`\log F(x)\ge(1-\log2-\varepsilon)x\log x`$.

This is the repository's new construction, proved in full. The Mertens-type tail (`mertens_tail_proved`) and the smooth-part estimate (`smoothPartBound`) it needs are also proved.

**Conditional:** `main_theorem` derives both limits $`\log F(x)/(x\log x)\to1-\log2`$ and $`k(x)/x\to1-\log2`$ from the hypothesis `MartinsUpper`. That hypothesis states Martins's published upper bounds (Theorems 1.1 and 1.7) and is not an axiom.

**Not formalized:** Martins's upper-bound argument, and the final section of proof.md on prescribing subsets of moduli.

## Checks

- `lake build Conjectures.Erdos1188CoveringSystems` succeeds. Every file compiles with `-DwarningAsError=true`.
- The axioms are `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom. One `maxHeartbeats` option in `Build.lean` only allows more elaboration time.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, audit.md, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially and found the definitions and hypotheses faithful and satisfiable. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
