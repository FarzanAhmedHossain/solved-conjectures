## Summary

Partial Lean formalization of the [Holroyd–Talbot results](results/holroyd-talbot/). The main theorem is proved in full, with no assumed theorem.

- `strict_weighted_star`: take a disjoint union of at least three complete multipartite graphs, each with at least two nonempty parts. Let $`\mu`$ be the minimum size of a maximal independent set, and give positive weights to a nonempty set of positive ranks with maximum $`r`$ and $`2r\le\mu`$. Every heaviest intersecting family of independent sets with these ranks is a full star. The boundary $`2r=\mu`$ is included.
- `strict_weighted_star_components`: the same theorem stated for the connected components of a finite graph.
- `independent_trace_bound`, `independent_trace_star_bound` and `independent_trace_strict`: the independent-trace inequality, the star bound and the strict case.
- `signedLift_star`, `signedLift_two_iff` and `signedLift_two_nonstar_iff`: the largest intersecting families of signed lifts of EKR bases.
- `exFamily_*`, `oneEdge_no_trace_iff` and `deletion_bound`: the near-extremal families without an independent trace.

**Difference from the written proof:** the compression, allocation and equality steps that the note cites from Borg–Holroyd and Peng–Wu are proved in the module.

**One exception in the written text:** Theorem 2 says that the centre of the star lies in a largest part of its component. This can fail when the only rank is one, because a single one-element set is then a heaviest family. The Lean theorem states the position of the centre for $`r\ge2`$, and for $`r=1`$ proves only that some star centred in a largest part attains the maximum. I noted this in the scope page and did not edit the written proof.

**Not formalized:** the clique-tree theorem, the recognition theorems and the two-component example. The unrestricted Holroyd–Talbot conjecture remains open. See [FORMALIZATION.md](results/holroyd-talbot/FORMALIZATION.md).

## Checks

- `lake build` of the new code succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- All 23 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The code is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with fifteen new modules. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is outside the ranked README table, so no rank changes. CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `17bf2b5683`. The local repository validators pass. `check_github_math.py` is left to CI. If #2737 merges first, the appended registration lists and HISTORY will need a refresh.
- An agent reviewed the formalization adversarially against the written proof, and two further rounds checked the repairs. No defect was found in the main theorem. One certificate statement was strengthened, and wording was corrected. This is not independent human review.
- **Existing Lean:** this work started before the search rule in #2738, so there was no search before writing. Before submission I searched the shared package and the pinned Mathlib by name for Erdős–Ko–Rado theorems, complete multipartite graphs and exterior powers. The modules use Mathlib's intersecting families, complete multipartite graphs and exterior powers, and I found no version of the target. I did not search the external libraries in `docs/lean-sources.md`. No external code is copied.
- Duplicate check: upstream `main`, the `research` branch and every PR head from #2736 on contain no Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
