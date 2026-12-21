## Summary

Lean formalization of the [Erdős 616 entry](results/erdos-616-local-transversals/). The upper bound of [LINEAR-ERRORS.md](results/erdos-616-local-transversals/LINEAR-ERRORS.md) is proved with its constant $`10^{-8}`$ and no unproved hypotheses.

Let $`r\ge3`$ and let $`\mathcal F`$ be an $`r`$-uniform family in which every nonempty subfamily spanning at most $`3r-3`$ vertices has a common vertex.
- `lt_of_lt_transversalNumber`: if $`t\ge1`$ and $`\tau(\mathcal F)\gt t`$, then $`r+2\gt(5+10^{-8})t`$.
- `transversalNumber_le`: $`\tau(\mathcal F)\le\lceil(r+2)/(5+10^{-8})\rceil`$.

The vertex type and the family may both be infinite. The transversal number is the least cardinality of a set meeting every edge, valued in `ℕ∞`.

The formalized argument covers the reduction to a finite family, the minimum-pair normalization, the comparison of rows, the starting triangle, the completion of splits, the [split lemma](results/erdos-616-local-transversals/SPLIT-SYMMETRY.md) and the final four-edge contradiction.

**Not formalized:** the finite three-row lemma used only for the older constant $`10^{-28}`$, and the known $`3/16`$ lower construction. The optimal coefficient is still open. The status is Complete for the stated partial theorem, as in other partial entries. See [FORMALIZATION.md](results/erdos-616-local-transversals/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`. It takes about 90 s and peaks near 3.8 GB. One theorem, `Setup.false`, raises `maxHeartbeats` to 2000000.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Complete. The entry is a partial-results bullet, not in the ranked README table, so no emoji changes. The CONTENTS bullet, the result pages, the verification guide and HISTORY are updated.
- The branch is up to date with the current upstream `main` (`6d65ffe471`). The local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every PR head from #2669 through #2714 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
