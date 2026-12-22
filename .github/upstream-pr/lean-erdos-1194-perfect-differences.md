## Summary

Partial Lean formalization of the [result on Erdős problem 1194](results/erdos-1194-perfect-differences/). The main theorem is proved in full, with no assumed theorem.

- `erdos1194_exponent_2_9999`: there is a set $`A`$ of positive integers such that every $`n\ge1`$ has exactly one representation $`n=a-b`$ with $`a,b\in A`$, and a real constant $`C`$ with $`a\le Cn^{2.9999}`$ for every such representation. Uniqueness and the bound on the larger endpoint are both explicit in the statement.
- `exists_perfect_of_primary`: the reduction to a primary family of pairs, with the greedy replacement step and the final selection (`proof.md`).
- `primaryOf`: the primary family itself, for $`p=9q`$ and every prime $`q\ge2^{10^9}`$.

**Difference from the written proof:** the written proof chooses fields, isomorphisms and rows at random. The Lean proof uses fixed polynomial projections modulo powers of $`X`$, $`X-1`$ and $`X+1`$. It chooses only the remaining free digits, by finite counting. The scope page lists the parameters.

**Not formalized:** the counting function in `density.md`, and the preliminary lemma in `nearby.md`, which the proof does not need. The optimal exponent remains open. See [FORMALIZATION.md](results/erdos-1194-perfect-differences/FORMALIZATION.md).

## Checks

- `lake build` of the new code succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- All 20 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The code is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with 22 new modules. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is outside the ranked README table, so no rank changes. CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `6c07f9c710`. The local repository validators pass. `check_github_math.py` is left to CI. This branch and #2747 append to the same lists, so whichever merges second will need a refresh.
- Three rounds of agent review compared the formalization with the written proof. No mathematical defect was found; the findings were linter warnings and wording. After the last round I removed one unused module and corrected three descriptions, then rebuilt. This is not independent human review.

## Search for existing Lean

The search was made before submission, not before writing.

| Searched | Found | Decision |
| --- | --- | --- |
| [schulzee/erdos1194-lean](https://github.com/schulzee/erdos1194-lean), whose statement is also in Formal Conjectures | a proof of $`a_n\le Cn^3/\log n`$, which has exponent three | not used; a different construction and a weaker bound |
| Pinned Mathlib: Sidon sets, difference sets | no match | written here |
| Shared package: perfect difference sets | no match; it has Sidon-set modules for other results | the Sidon code used here is written in the module |
| Web search for a Lean proof with an exponent below three | no match | |

I did not search the other libraries in `docs/lean-sources.md`, and the erdosproblems.com thread could not be opened. No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs #2737 and #2750 contain no Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
