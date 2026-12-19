## Summary

Partial Lean formalization of [sample compression and fractional Helly order](results/sample-compression-votes/), a partial result on ProofAtlas 218. The entry is in the partial-results list, not the ranked README table, so no emoji changes; its landing page and CONTENTS bullet now record partial Lean status. The linear sample compression conjecture itself stays open.

**Proved unconditionally ([PROOF.md](results/sample-compression-votes/PROOF.md)):**
- `intersection_inequality`: for a finite family of primal VC dimension at most $`d`$ and any probability vector, $`p^{2^r}\le(d+1)\,r\,\delta`$ with $`r=2^d`$. Here $`p`$ is the probability that $`r`$ independent draws intersect and $`\delta`$ is the largest point probability.
- `fracHelly_order_sharp` and `fracHellyGen_order_sharp`: the fractional Helly order is exactly $`2^d`$, with the sharpness family `memb`; `memb_vcDim_eq` computes its VC dimension.
- `voting_lower` and `majority_lower`: the voter lower bounds, for every well-order of the class.

**Proved from the explicit hypothesis `EpsNetTheorem`:** `voting_upper` and `majority_upper`, the matching voter upper bounds. The strict-majority count is exactly $`2^{d+1}-1`$. `EpsNetTheorem` is the weak, non-quantitative form of the Haussler–Welzl $`\varepsilon`$-net theorem. Finite minimax is derived from Mathlib’s Sion theorem, not assumed.

**Not formalized:** the $`\varepsilon`$-net theorem itself; the message-size remark; the proper one-point compression scheme in the Scope section.

## Checks

- `lake build Conjectures.SampleCompressionVotes` succeeds under the default lakefile, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode, with one new module.
- The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`d1f6b6026`, after #2636). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
