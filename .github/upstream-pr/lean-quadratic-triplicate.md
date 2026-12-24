## Summary

A Lean formalization of most of the [order-three symmetry result for quadratic 3-to-1 functions](https://github.com/1337isnot1337/solved-conjectures/tree/35855b2cf21875f654eded544524c7aa9d482c02/results/quadratic-triplicate-functions). Namespace `Conjectures.QuadraticTriplicate`:

- `finrank_changeSpace`, `card_changeSpace_ne_two`, `card_changeSpace_ne_four` and `project_invariant`: for m ≥ 3, a projection dropping two output bits that is unchanged by a fixed-point-free order-three linear map forces the map itself to be unchanged. `exF_triplicate`, `exJ_rot` and `exF_card` give the dimension-four example. The image parameters of the source paper are proved, not assumed.
- `Triplicate.fibresCompat_sum_zero`: two compatible fibres both have zero sum, so a violating fibre is isolated.
- `Triplicate.local_criterion`, `local_criterion_full` and `neighbour_bound`: a fibre with more than 19Q/192 − 1 compatible neighbours forces a linear order-three symmetry, and with it both conjectured properties.
- `Triplicate.cond1_imp_cond2`, `cond2_imp_cond1`, `cond2_imp_cond3`, `cond3_imp_cond4` and `exists_u`: the symmetry, the triple summation condition, the absence of balanced forms and the existence of a good input, in the directions RADICALS.md proves first.

No theorem is assumed. **Not** formalized: the step from the good-input condition back to the symmetry (the degree-two stability lemma with the Reed–Muller weight bound), the witness counting identity, the pair-density form of the neighbour bound and the Python enumerations. The status is partial, and both conjectures of the source paper remain open.

## Checks

- `scripts/verify_lean_target.py` on the root module passes: warnings-as-errors compile, audit of every declaration and kernel replay.
- The theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The 13 modules are registered in the usual places and `lean_delta.select` picks delta mode. The full project audit is left to CI.
- Status rows, CONTENTS, result pages and HISTORY are updated. Local repository validators and the math rendering check on the changed pages pass.
- An agent reviewed the definitions and statements adversarially against the written proofs. This is not independent human review.
- No existing Lean proof of these theorems was found in upstream `lean/` or `integrations/`. No instance with m ≥ 3 is exhibited in Lean, so the m ≥ 3 theorems have no formal witness that their hypotheses are satisfiable.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
