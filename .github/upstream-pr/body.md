## Summary

Contributed from the fork [FarzanAhmedHossain/solved-conjectures](https://github.com/FarzanAhmedHossain/solved-conjectures). Adds Lean 4 formalizations (Lean 4.35.0, pinned Mathlib) for four written results that had no Lean verification:

| Result | Lean status | Main declarations |
| --- | --- | --- |
| Cyclic additive (511, 7, 1)-design | Complete | `CyclicAdditiveSteiner511.exists_cyclic_additive_steiner_511_of_elementary` |
| Signed three-stamp range, h = 60k − 1 | Complete (value of M(h) and every extremal set) | `SignedThreeStamp.main_theorem` |
| Planar subtraction game (Larsson–Saha–Yokoo / Gurvich–Vyalyi) | Complete | `PlanarSubtractionGame.win_binomial`, `larsson_saha_yokoo_conjecture57`, `gurvich_vyalyi_conjecture2_false` |
| Gajser–Mohar normal covers | Partial: both main bounds; the permutation bound is not formalized | `GajserMoharNormalCover.card_le_sum_pow`, `exists_normalCover_card_eq` |

Each result directory gains a `FORMALIZATION.md` scope page. The modules are registered in `lean/Conjectures.lean`, the `ProofAudit.lean` required list and `scripts/verify_lean.sh`. Their status rows move from `docs/lean-status-written.md` to `docs/lean-status.md`, and the README emojis, `CONTENTS.md`, landing pages and `HISTORY.md` are updated. Ranking is unchanged.

## Checks run locally

- Every module compiles with `lake env lean -DwarningAsError=true`. `lake build` passes for each; `CyclicAdditiveSteiner511` needs the `-M8192` limit that `verify_lean.sh` applies in CI.
- `#print axioms` shows only `propext`, `Classical.choice` and `Quot.sound`. There is no `sorry`, `native_decide` or custom axiom.
- Each module had an adversarial faithfulness review by a separate agent. The reviews found no mathematical issues; documentation nits were fixed.
- These passed: `check_readme_verification.py`, `check_lean_docs.py`, `test_build_site.py`, `build_site.py`, `check_site.py`, every `scripts/test_*.py`, and `plan_accepted_lean.py --self-test`.
- Not run locally:
  - `check_github_math.py`: its GitHub rendering API is blocked in this session.
  - The full `verify_lean.sh` package gate: it needs a whole-package build.

Both are left to CI.

These are Lean verifications of original repository results (three contributed by NHLOCAL). The Lean code was written fresh under the pinned toolchain and does not reuse the contributor's Lean 4.19 sources.

## Review

No independent human review. Please check the formal statements against the written theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

