## Summary

Completes the Lean proof of the [ratio of strong and weak orders](https://github.com/1337isnot1337/solved-conjectures/tree/cfe22227b4a776e954616e0cbd3c90c32379ee28/results/le-qiu-order-ratio), an answer to a problem of Lê and Qiu. For a finite abelian group $`G`$, $`g(G)`$ is the largest ratio $`t/h`$ of the strong order to the weak order over all subsets with both orders finite, and $`D(n)`$ is the least weak order of a pair $`\{a,a+1\}`$ in $`\mathbb Z/n\mathbb Z`$. The older module had the lower bound, and the asymptotic only under Kneser's theorem as a hypothesis. The new module proves the whole written theorem with no hypothesis.

- `ratio_le` and `ratio_eq_iff`: in every abelian group of order $`n\ge10`$ the ratio is at most $`(n-1)/D(n)`$. Equality holds exactly for pairs with generating difference and weak order $`D(n)`$.
- `g_eq` and `g_lt_of_not_isAddCyclic`: $`g(\mathbb Z/n\mathbb Z)=(n-1)/D(n)`$ for $`n\ge10`$, and every noncyclic abelian group of order $`n`$ has a smaller maximum.
- `g_two` and `g_small`: the maxima for orders two to nine.
- `g_asymptotic` and `g_isBigO`: $`g(\mathbb Z/n\mathbb Z)=\sqrt{n/3}+O(n^{1/4})`$, now unconditional.
- `large_set_bound`: a set with at least three elements has $`2t\le n`$ and $`2t\le(h+1)^2`$ in every finite abelian group.

**Differences from the written proof:** Rødseth's theorem is not used. For $`n\ge10000`$ the pair is given by an explicit choice of parameters, and for $`10\le n\lt10000`$ the kernel evaluates a search over the same parameters. The triples at the two possible ties, $`n=17`$ and $`n=25`$, are also checked in the kernel. Orders up to nine need no enumeration.

**Not formalized:** nothing of the written theorem. Rødseth's upper bound for $`D(n)`$ and the table of numerical maxima for orders two to nine are not stated in Lean. The header of the older module still describes Kneser's theorem as a hypothesis, which is right for that module. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/cfe22227b4a776e954616e0cbd3c90c32379ee28/results/le-qiu-order-ratio/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 40 seconds. The imports are narrow, not `import Mathlib`.
- All 14 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (190) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `verify.py` and a kernel replay of the new module with its imports from this repository pass.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. It found no error in the statements or proofs. Its two remarks were about wording on the scope page, which is corrected. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | `PlagneExactOrder.kneser_general`, Kneser's theorem for every abelian group. `LeQiuOrderRatio` has the definitions, the Wong–Coppersmith bound and the covering lemma for pairs | both imported and not changed |
| Pinned Mathlib | equivalences for cyclic groups, stabilizers, `Nat.sqrt`. No Kneser addition theorem by name | used |
| [CSLib Frontier](https://github.com/cslib-community/cslib-frontier) | Kneser's theorem, and small sets whose k-fold sumset is a cyclic group | not needed |
| LeanCamCombi | lists Kneser's theorem in its README; the file was not read | not needed |
| PaperLib, TauCeti, OpenAI's collection, Lean Pool, the Prove2Me missions, GitHub repository search and web search, as far as the pages could be read | no Lean proof of the order ratio or of the diameter estimates for two steps | nothing copied |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
