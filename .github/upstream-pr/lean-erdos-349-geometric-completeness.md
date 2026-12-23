## Summary

Proves in Lean the partial theorem of [Erdős–Graham 349 on geometric floors](https://github.com/1337isnot1337/solved-conjectures/tree/017a3c25ad60767997913c756bcb290d0f4464bd/results/erdos-349-geometric-completeness). **Erdős–Graham 349 remains open**: this covers bases below the plastic constant, as the written result does.

- `Erdos349.erdos349_algebraic` and `algebraic_complete_iff`: for an algebraic base $`\alpha`$ below the plastic constant and $`t>0`$, every large integer is a sum of terms $`\lfloor t\alpha^n\rfloor`$ with distinct indices if and only if a finite prefix represents all residues modulo an integer depending only on the base (explicitly, from its minimal polynomial).
- `rational_complete_iff`, `five_quarters_complete_iff`: modulus $`\mathop{\mathrm{lcm}}(1,\ldots,p-1)`$ for $`p/q`$, hence 12 at $`5/4`$.
- `real_bases_mod_six`, `fixed_base`, `fixed_multiplier`: the modulus 6 and odd-term statements outside countable exceptional sets.
- `strong_complete_iff_of_ratio`: the completeness-after-finite-deletion criterion for ratios below the plastic constant.
- `distinct_values`, `distinct_values_deleted`, `distinct_values_strong`: the same under the distinct-values convention.

The external inputs (Fan's theorem in the countable-spectrum case and lemmas, Siegel's least Pisot number theorem) are proved here, so no theorem is assumed. The algebraic argument differs from the written one in two places, described in [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/017a3c25ad60767997913c756bcb290d0f4464bd/results/erdos-349-geometric-completeness/FORMALIZATION.md).

**Not formalized**, from [single-ray.md](https://github.com/1337isnot1337/solved-conjectures/blob/017a3c25ad60767997913c756bcb290d0f4464bd/results/erdos-349-geometric-completeness/single-ray.md): the modulus 2 refinement for $`\alpha\le 6/5`$, the Hausdorff dimension bound, and the remark that the method stops at the plastic constant.

## Checks

- `scripts/verify_lean_target.py` on the new root passes: every file in the closure compiles with warnings as errors, every declaration is audited and the kernel replay succeeds.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list, and `lean_delta.select` picks delta mode. I did not run the full project audit locally; it is left to CI.
- The status row moves from `docs/lean-status-written.md` to `docs/lean-status.md`; CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `e7623cef6c`. The local repository validators pass, and the comparison of `check_github_math.py` with GitHub's renderer passes on the changed result pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh.
- An agent reviewed the statements adversarially against the written proof. It judged them sound and found coverage gaps (finite deletions and the distinct-values convention), which are now filled. It did not line-audit the long proofs. This is not independent human review.

## Search for existing Lean

Coverage of external libraries was incomplete. Upstream `main`, `research` and the open PRs contain no other Lean proof of this result, and pinned Mathlib has no completeness theory for these sequences.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
