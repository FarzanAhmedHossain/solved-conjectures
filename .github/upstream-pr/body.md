## Summary

Partial Lean formalization of [Liu–Mubayi’s conjecture on jumps below 4/9](results/liu-mubayi-nonjump/), README rank 10. Its README emoji changes from ⬜ to 🟡.

**Proved, with no hypotheses ([CHAIN.md](results/liu-mubayi-nonjump/CHAIN.md)):**
- `LiuMubayiNonjump.liu_mubayi_nonjump_below_one_third`: there is $`\alpha`$ with $`0.33025\lt\alpha\lt0.331`$ that is not a jump for 3-uniform hypergraphs. Jumps are defined by edge counts over $`\binom nr`$, as in Erdős and Frankl–Rödl.
- `liu_mubayi_conjecture_lower_false`: the lower assertion of Liu and Mubayi’s Conjecture 1.2 fails.
- `not_jump_of_seq`: the Frankl–Rödl blow-up criterion, proved in Lean rather than assumed.

The chain’s rational polynomial certificate is in the submodule `LiuMubayiNonjump.Certificate` and is checked with `norm_num` and `linarith`, without `native_decide`.

**Not formalized:** the interval in $`(0.4,0.405)`$ and the left neighbourhood of $`4/9`$ from [PROOF.md](results/liu-mubayi-nonjump/PROOF.md), and the cut construction.

## Checks

- `lake build Conjectures.LiuMubayiNonjump` succeeds, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`, with every submodule before its importers; `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
