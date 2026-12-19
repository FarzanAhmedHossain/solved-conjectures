## Summary

Full Lean formalization of the [Chandran–Di Stefano–Haritha–Thomas–Tuite general-position conjecture](results/general-position-nordhaus-gaddum/), README rank 235. Its README emoji changes from ⬜ to ✅.

**Definitions:**
- `IsGPSet G S`: no geodesic (a walk whose length equals `G.dist`) contains three distinct vertices of `S`. Vertices in different components impose no condition, as in the written proof.
- `igpChromaticNumber G`: the least $`k`$ with a colouring `V → Fin k` whose classes are independent and in general position.

**Proved, with no hypotheses ([PROOF.md](results/general-position-nordhaus-gaddum/PROOF.md)):**
- `igp_add_igp_compl_le`: $`\chi_{gp,i}(G)+\chi_{gp,i}(\overline G)\le n+1`$ for every finite simple graph.
- `igp_mul_igp_compl_le`: $`\chi_{gp,i}(G)\,\chi_{gp,i}(\overline G)\le((n+1)/2)^2`$ in the reals.
- `igp_add_chiOn_compl_le` and `igp_add_chromaticNumber_compl_le`: the mixed inequality (1), $`\chi_{gp,i}(G)+\chi(\overline G)\le n+1`$, the second with Mathlib's `chromaticNumber`.
- `gallai`: a vertex-critical induced subgraph with connected complement has $`2\chi\le|C|+1`$. The written proof cites this from the literature. Here it is proved by an alternating-path argument adapted from Stehlík, with the Tutte–Berge barrier derived from Mathlib's `tutte` theorem.

**Not formalized:** the finite checker `verify.py`. The separate monophonic product assertion is a different entry.

## Checks

- `lake build Conjectures.GeneralPositionNordhausGaddum` succeeds under the default lakefile, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode, with eight new modules (the root and seven supporting files).
- The status row moved to `docs/lean-status.md` as Complete. CONTENTS, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`d1f6b6026`, after #2636). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
