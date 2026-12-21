## Summary

Lean formalization of the [minimum-overlap entry (Erdős 36)](results/erdos-36-minimum-overlap/). The partial theorem of [PROOF.md](results/erdos-36-minimum-overlap/PROOF.md) is proved with no assumed hypotheses.

`cStar` is the infimum of the peak overlap over balanced measurable densities, and `momentBound n m` is the finite relaxation $`L_{n,m}`$.
- `moment_sandwich`: $`L_{n,m}\le c_*\le(nL_{n,m}+2m)/(n+m)+1/(6m^2)`$ for $`1\le m\le n`$ and $`n\ge2`$.
- `moment_rate`: the error is $`O(n^{-2/3})`$ at $`m=\lceil n^{1/3}\rceil`$. `moment_rate_explicit` gives the constant 5.
- `reconstruction_spec`: the explicit reconstructed profile is a balanced density with the peak bound (4).
- `secant_sandwich`, `central_overlap_bound` and `two_prefix_test`: the version with convex branches, the fixed-grid inequality (1) and the two-prefix inequality (5).

**The published profiles.** `published_mixture_gram_ne` excludes every reweighting of the 262 listed profiles whose averaged overlaps are at most 0.382. `published_example_cap` and `published_example_gram_ne` show that the three published mixtures meet that cap and are excluded.
- The integer checks use `decide +kernel`, with proved soundness theorems.
- `MixtureData.lean` transcribes Sonny’s CC BY 4.0 data, credited in the file header. The transcription is outside the kernel’s guarantee. An independent script compared all 262 profiles, the three weight vectors and the 12 direction intervals with the JSON files and found them equal.

**Not formalized:** the identification of $`c_*`$ with Erdős’s discrete problem, which is a cited theorem and is not used. The exact value of $`c_*`$ is still open. The status is Complete for the stated partial theorem, as in other partial entries. See [FORMALIZATION.md](results/erdos-36-minimum-overlap/FORMALIZATION.md).

## Checks

- `lake build` of the modules succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`. `MixtureCheck` takes about 65 s and peaks near 1.4 GB.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with 6 new modules. I did not run the full project audit or the kernel replay locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Complete. The entry is a partial-results bullet, not in the ranked README table, so no emoji changes. The CONTENTS bullet, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `a4830071c6`. The local repository validators pass. `check_github_math.py` is left to CI.
- Agents reviewed the formalization adversarially against the written proof. A second pair of reviews covered the published-mixture theorems and the data, which were added after the first. They found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every PR head from #2700 through #2717 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
