## Summary

Partial Lean formalization of [Binary Sidon spaces and cyclic orbit codes at half dimension](results/binary-sidon-spaces/), README rank 66. Its README emoji changes from ⬜ to 🟡.

**Proved, with no hypotheses:**
- `BinarySidonSpaces.no_binary_sidon_space`: for every $`k\ge4`$ and every $`k`$-dimensional $`\mathbb F_2`$-subspace $`V`$ of `GaloisField 2 (2*k)`, some $`t\notin\{0,1\}`$ has $`\dim(V\cap tV)\ge2`$, with Mathlib's pointwise $`t\bullet V`$.
- `exists_large_intersection`: the same for any finite field of characteristic 2 with $`2^{2k}`$ elements.

The proof is the repository's power-sum and polynomial-identity argument, ending with the root count that contradicts $`q\ge16`$.

**Not formalized:** the cyclic orbit code consequences (the subfield spread at distance at least $`2k-2`$ and the maximum distance $`2k-4`$) and the examples for $`k\le3`$.

## Checks

- `lake build Conjectures.BinarySidonSpaces` succeeds, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the audit or review file, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
