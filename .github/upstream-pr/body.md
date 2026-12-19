## Summary

Partial Lean formalization of [Blanco–Criado–Santos on cosimple zonotope containment](results/cosimple-zonotope-containment/), README rank 122. Its README emoji changes from ⬜ to 🟡.

**Proved, with no hypotheses:**
- `CosimpleZonotopeContainment.question_1_17_negative`: $`U`$ is spanning, cosimple, has nonzero and pairwise non-parallel generators, and no strong lonely runner list of 37 vectors in $`\mathbb Z^{36}`$ has a translate of its zonotope inside $`Z[U]`$.
- `contained_cosimple_eq_up_to_signs`: any spanning cosimple list $`w`$ of nonzero vectors with a translate of $`Z[w]`$ inside $`Z[U]`$ equals the generators of $`U`$ up to order and signs.
- `no_37_generator_cosimple_inside` and `U_dependence_iff`: the dependences of $`U`$ are exactly the Gale matrix rows, so $`U`$ presents $`\mathbb Z^S/A\mathbb Z^2`$.

The finite facts use kernel `decide` only.

**Not formalized:** the general families for every generator excess $`k\ge2`$ and arbitrarily large dimension (Sections 2 and 4 in general), and the step from a zonotope to its reduced generator list, which FORMALIZATION.md marks as an informal corollary.

## Checks

- `lake build Conjectures.CosimpleZonotopeContainment` succeeds, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the audit or review file, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
