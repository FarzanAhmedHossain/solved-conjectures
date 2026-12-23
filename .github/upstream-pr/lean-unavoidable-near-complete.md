## Summary

Proves [the near-complete estimate for unavoidable hypergraphs](https://github.com/1337isnot1337/solved-conjectures/tree/70455817c7763f958c12a23a0c6b809403cbb71b/results/unavoidable-near-complete) in Lean, with no assumed theorem. This answers Question 6.5 of Bucić, Draganić, Sudakov and Tran. The entry had no Lean work before.

Let $`r\ge3`$, $`0\lt\delta\lt1`$, $`N=\binom nr`$ and $`m=N-e`$. For all sufficiently large $`n`$ and all $`\delta N\le e\le N`$:

- `order_of_magnitude`: the largest number of edges of an $`r`$-graph that occurs in every $`n`$-vertex $`r`$-graph with $`e`$ edges has order $`\min\{n^r,\,n^{r+1}\log n/m\}`$, read as $`n^r`$ when $`m=0`$. The constants and the threshold depend only on $`r`$ and $`\delta`$.
- `largest_unavoidable_order`: the same bounds for that maximum itself.

The written proof quotes a graph theorem of Bucić, Draganić and Sudakov for the range with few missing edges. The Lean proof does not assume it. It takes a bipartite graph with a domination property, found by a counting argument, and places it with Hall's theorem. For more missing edges it packs different complete multipartite copies, which avoids the repeated convexity estimate of the written proof.

The official goal `Prove2MeNearComplete.order_of_magnitude` follows from this theorem in a scratch file.

**Not formalized:** the second estimate of the written result, for $`N-\mathrm{un}_r(n,N-m)`$ with $`1\le m\le n\log n`$. See the new page [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/70455817c7763f958c12a23a0c6b809403cbb71b/results/unavoidable-near-complete/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 35 seconds. The imports are narrow, not `import Mathlib`.
- All 9 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (88) and changes from ⬜ to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `28328e8583`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. A kernel replay of the new module passes, and so does `check.py`.
- An agent reviewed the formalization adversarially against the written proof and read the Lean statements, definitions and main assembly, leaving the internal proofs to the compiler. It found one outdated sentence on the result page, which is corrected, and no defect in the code. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects. Coverage of the external libraries was incomplete.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | counting and estimate lemmas in the `Unavoidable` modules for the neighbouring vanishing-density result | `UnavoidableUpper` and `UnavoidableEstimates` imported |
| Pinned Mathlib | no Kővári–Sós–Turán bound or dependent random choice seen | Hall's theorem and general counting lemmas imported |
| PaperLib, TauCeti, CSLib Frontier and the OpenAI catalogue (partial listings), web and GitHub search | no proof of this theorem or of the quoted graph theorem | nothing copied |

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this theorem.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
