## Summary

Partial Lean formalization of [Kusner’s conjecture in Manhattan space](results/kusner-l1/). The commuting-symmetry theorem is fully proved.

**Proved ([symmetry theorem](results/kusner-l1/symmetry.md)), with no hypotheses:**
- `kusner_l1_commuting_symmetry`: let a set $`G`$ of signed coordinate permutations preserve an equilateral set $`\{p_i\}`$ of $`m\ge2`$ points in $`\ell_1^d`$ and act on it transitively. Suppose its invariant matrices commute. Then $`m\le2d`$, and $`m=2d`$ only when the set is $`\{\pm e_j/2\}`$ up to translation and scaling.
- `kusner_l1_commuting_symmetry_unsigned`: $`m\le d`$ for unsigned coordinate permutations.
- `kusner_l1_transitive_abelian`, `kusner_l1_transitive_abelian_unsigned` and `kusner_l1_pair_swaps`: commuting maps and pairwise interchanges satisfy the hypothesis. `kusner_l1_commuting_symmetry_group` is the group form, and `example_conclusion` is a sanity check on the cross-polytope.

The proof follows the written argument: the Gram identity as a weighted sum of threshold matrices, followed by the rank-maximal combination argument.

**Not formalized:** the general upper bound $`(d/\pi)\log d+O(d\sqrt{\log d})`$, the axis-pairs theorem and the other partial results of this entry. The commuting-map form assumes that the maps commute on all of $`\mathbb R^d`$, which is slightly stronger than an abelian action on the set alone. See [FORMALIZATION.md](results/kusner-l1/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is a partial-results bullet, not in the ranked README table, so no emoji changes. The CONTENTS bullet, the landing page, symmetry.md, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`0f68c6610`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every open PR head through #2689 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
