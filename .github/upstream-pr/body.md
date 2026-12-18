## Summary

Partial Lean formalization of [Rank and affine obstructions for the Erdős box problem](results/erdos-1158-affine-boxes/). This entry has no row in the README Results table.

**Proved:**
- `table_rank_ge_of_eight_le` and `table_rank_ge_of_odd`: take four label sets of size $`q^d`$, so each part (labels × field) has $`q^{d+1}`$ vertices, and a box-free table $`M+w_1+w_2+w_3+w_4=0`$. Then the table has rank at least $`d+1`$ after centering across each of the three splits into two pairs. This holds for every finite field when $`d\ge8`$, and for fields of odd order when $`d\ge6`$.
- `threePart_hasBox_of_odd`: the three-part affine construction always contains a box in odd characteristic, for arbitrary coefficient arrays and offsets.
- `rect_test_at` and `rect_test_at_dual`: the rectangle test for a fixed rectangle.

**Not formalized:**
- even $`q`$ with $`d\in\{6,7\}`$ (seven.md, and the Hurwitz–Radon and trace-pairing steps);
- the even-characteristic structure $`A=\tau(u+v)`$ and classification.md;
- the finite-difference line theorem (skew.md).

## Checks

- The module compiles with `-DwarningAsError=true`, and `lake build Conjectures.Erdos1158AffineBoxes` succeeds.
- The axioms of the ten audited declarations are `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, landing page, REVIEW note, verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
