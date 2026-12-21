## Summary

Lean formalization of the [Mauldin circle subgroup entry](results/mauldin-circle-origami/). The whole theorem in "The question and a quantitative answer" of [PROOF.md](results/mauldin-circle-origami/PROOF.md) is proved with no unproved hypotheses.

`exists_circle_subgroup` takes countably many Hausdorff gauges and any $`\omega(r)\to\infty`$ as $`r\downarrow0`$. It gives one subgroup $`G`$ of the unit circle, a countable union of compact sets, such that:
- every finite power of the field $`\mathbb Q(G)`$ has Hausdorff dimension zero and zero measure for each gauge;
- every countable cover of $`G`$ by arbitrary sets has a member meeting $`G`$ in a set of lower box dimension one, with $`\omega(r)\,rN(r)\to\infty`$;
- every countable cover of $`\mathbb Z[G]`$, or of the origami set $`R(G)`$, has a member containing a bounded piece of lower box dimension two, with $`\omega(r)\,r^2N(r)\to\infty`$.

Three further statements are derived from it:
- `mauldin_problem_4_8` answers the question as asked.
- `exists_circle_subgroup_dimH_field_eq_zero` is the short form for the field.
- `exists_circle_subgroup_dimH_origamiSet_eq_zero` states the conclusion for the ring and the origami set.

**Definitions.** Hausdorff dimension and gauge measures are Mathlib’s `dimH` and `mkMetric`. `lowerBoxDim` is defined from Mathlib’s `externalCoveringNumber`. `isLeast_covering_number` and `lowerBoxDim_eq_liminf_real` match it to the usual definition on nonempty bounded sets.

**Not formalized:** Section 3 of PROOF.md, which enlarges $`G`$ using published theorems of Yu, Edgar and Miller, and Buhler and coauthors. The theorem that $`R(G)`$ is a ring is also not formalized, and the Lean statement treats it as a set. I marked the entry ✅ because its stated theorem is fully proved. If you would rather count Section 3 towards the status, 🟡 is the alternative. See [FORMALIZATION.md](results/mauldin-circle-origami/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Complete. The CONTENTS table cell becomes Complete with a scope link and the README emoji changes from ⬜ to ✅. The landing page, REVIEW.md, the verification guide and HISTORY are updated.
- The branch is up to date with the current upstream `main` (`e3f27a8fdd`). The local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every PR head from #2669 through #2713 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
