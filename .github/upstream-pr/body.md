## Summary

Complete Lean formalization of [Chae–Lee’s vanishing exponent conjecture](results/chae-lee-large-order/), README rank 122. Its README emoji changes from ⬜ to ✅.

**Proved, with no hypotheses:**
- `ChaeLeeLargeOrder.selection_lemma`: display (2) of PROOF.md, the common-summand selection, for any abelian group, with $`\lambda=(1-1/b)^2`$ and $`m=\lceil4kN^{1/L}\rceil`$.
- `main_theorem`: for $`b,L\ge2`$ and $`k\ge b^L`$ there is $`n_0`$ such that every finite abelian group of order $`n\ge n_0`$ has $`S`$ with $`\lvert G\setminus S\rvert\le42k^2n^{1/L+1-\lambda}\log(2n)`$ that is not a $`k`$-fold sumset. $`n_0`$ depends only on $`b,L,k`$.
- `exponent_tends_to_zero` and `exponent_quantitative`: the upper exponent tends to zero as $`k\to\infty`$, uniformly over groups. `threshold_lt` covers the exponent inequality.

The proof of the projection estimate (1) uses Han's inequality rather than entropy; FORMALIZATION.md says so.

**Not formalized:** nothing in the stated theorem. The sharp exponent at fixed $`k`$ is open and is not claimed.

## Checks

- `lake build Conjectures.ChaeLeeLargeOrder` succeeds, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Complete. CONTENTS, the landing page, the audit or review file, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
