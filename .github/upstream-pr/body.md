## Summary

Partial Lean formalization of [Alon–Friedgut–Kalai–Kindler’s random independent-set conjecture](results/afkk-random-induced-subgraphs/), README rank 66. Its README emoji changes from ⬜ to 🟡.

**Proved, with no hypotheses:**
- `AFKKRandomInducedSubgraphs.main_theorem`: for every $`0\lt p\le1`$ there are graphs $`G_j`$ on $`n_j\to\infty`$ vertices with $`\alpha(G_j)\ge pn_j/4096`$ and $`\Pr[\alpha(G_j[W_p])=\alpha(G_j)]\ge1-2^{-(j+8)^3}`$. The probability is the explicit weighted sum over vertex subsets, `retainProb`.
- `not_AFKKConjecture29`: Conjecture 2.9 of arXiv:2208.06858v2 is false. `AFKKConjecture29` matches the source: a monotone $`\varepsilon\colon(0,1/2)\to(0,1/2)`$ with $`\mathbb E_W[\alpha(G[W])/n]\le a-\varepsilon(a)`$ for every graph on $`n\ge1`$ vertices with $`\alpha=an`$, for fair $`W`$.
- `padded_graphs`: the padding to independence ratio exactly $`1/8192`$.

**Not formalized:** Conjectures 2.8 and 5.1 and the regular version, which the README counts with this result.

## Checks

- `lake build Conjectures.AFKKRandomInducedSubgraphs` succeeds, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the audit or review file, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
