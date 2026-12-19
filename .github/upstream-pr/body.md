## Summary

Partial Lean formalization of [Johnson’s question on blocks in nearly Sidon sumsets](results/johnson-nearly-sidon-blocks/), README rank 122. Its README emoji changes from ⬜ to 🟡.

**Proved, with no hypotheses:**
- `JohnsonNearlySidonBlocks.nearly_sidon_long_blocks`: for every $`h\ge2`$ and every real $`f\to\infty`$ there are finite sets $`A_n`$ of $`n`$ positive integers (for large $`n`$) such that, simultaneously for every $`r+s=h`$, $`rA_n-sA_n`$ has at most $`f(n)`$ maximal blocks, every block has length at least $`n^h/f(n)`$, and $`\lvert rA_n-sA_n\rvert\big/\bigl(n^h/(r!s!)\bigr)\to1`$.

This is Part 2 of the result (construction.md): the signed Vandermonde and CRT cover, mixed-radix special digits, the interval identity with carry correction, the counting and size bounds, and the diagonalization over $`q\to\infty`$. Ten submodules are registered in dependency order.

**Not formalized:** Part 1 (divergence.md: $`\min_d b_d(rA-sA)\to\infty`$) and the order-two location bound $`A_n\subseteq[1,(2+o(1))n^2]`$.

## Checks

- `lake build Conjectures.JohnsonNearlySidonBlocks` succeeds, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`, every submodule before its importers; `replay_plan` accepts the replay list. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the audit or review file, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
