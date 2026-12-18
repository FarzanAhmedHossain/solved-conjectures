## Summary

Full Lean formalization of the [Davies–Kang occupancy entry](results/davies-kang-occupancy/), README rank 10. Its README emoji changes from ⬜ to ✅.

- `DaviesKangOccupancy.davies_kang_occupancy`: for every finite simple graph and every $`\lambda>0`$, the hard-core occupancy (the ratio of the two finite sums over `G.IsIndepSet`) is at least $`\sum_v\lambda/(1+(d(v)+1)\lambda)`$. Equality holds exactly when every two distinct vertices joined by a walk are adjacent, that is, for disjoint unions of cliques.
- `DaviesKangOccupancy.davies_kang_weighted`: the weighted form with arbitrary activities $`x_v\ge0`$ and closed-neighbourhood denominators. Its equality case is a disjoint union of cliques on the support.
- Both statements use only Mathlib's `IsIndepSet`, `degree`, `neighborFinset`, `Reachable` and `induce`. Their only hypotheses are $`\lambda>0`$ and $`x\ge0`$, as in the written proof.
- There is one deviation from the written proof. The positive-correlation step in SQUARES.md section 1 uses a Markov-chain coupling. The Lean proof gets the same inequality from Mathlib's four functions theorem (`fkg`). [FORMALIZATION.md](results/davies-kang-occupancy/FORMALIZATION.md) records this.

The proof is about 4,700 lines across 11 submodules, with narrow Mathlib imports.

## Checks

- `lake build Conjectures.DaviesKangOccupancy` succeeds under the default lakefile options. Each file compiles with `-DwarningAsError=true`.
- `#print axioms` for both theorems reports `[propext, Classical.choice, Quot.sound]`.
- There is no `sorry`, `admit`, `native_decide`, `implemented_by`, `extern` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md`. CONTENTS, landing page, audit note, verification guide and HISTORY are updated.
- These pass locally: `check_readme_verification.py`, `check_lean_docs.py`, `test_build_site.py`, `build_site.py` + `check_site.py`, `test_verify_lean_config.py`, `test_lean_workflow.py`, `plan_accepted_lean.py --self-test` and the scripts unittest suite.
- `check_github_math.py` could not be run locally because the GitHub Markdown API is unreachable here, so CI runs it.
- The Lean was rebuilt in a cloud container, not on homelab. An agent reviewed the formalization adversarially for faithfulness and soundness. This is not independent human mathematical review.
- Duplicate check: before submission I checked upstream `main` and every open PR head. None contains a `DaviesKangOccupancy` module or Lean status for this entry.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
