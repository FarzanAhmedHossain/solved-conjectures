## Summary

Formalizes the written proof on [Sudakov's conjecture on degenerate Ramsey numbers](https://github.com/1337isnot1337/solved-conjectures/tree/b4b0c52ba0d67451980f179d3174ae471f393aa5/results/sudakov-degenerate-ramsey). The status is **complete** (✅) for the theorems of that page, which are a partial result: the conjectured linear exponent stays open. No published theorem is assumed.

**Proved**, for every d ≥ 1 and every d-degenerate graph H on n ≥ 1 vertices

- `exists_subquadratic_bound`: r(H, H) ≤ n · 2^(C d^(3/2) log²(2d)) with one absolute constant C. `ramsey_le_subquadratic` gives C = 16 · 10²⁰.
- `ramsey_le_order` and `ramsey_le_maxDegree`: the two bounds of `LAYERS.md`, which use the order or the maximum degree in the exponent.
- `ramsey_eq_rpow_of_log_cube`: r(H, H) = n^(1+o(1)) when d log³(2d) = o(log n).
- `logb_ramsey_order`: log r(H, H) has order d(H) + log n in the same range of degeneracies.
- `core_lemma_explicit`: the lemma of `CORE.md`, for every d ≥ 1.
- `linear_exponent_necessary`: no exponent smaller than about d/2 works for all d-degenerate graphs.

**Differences from the written proof**

- The main theorem has two cases, according to the maximum degree. The written proof treats them together.
- The numerical parameters differ, and no lower bound on d is needed.

**Not covered**

- Sudakov's conjecture itself.
- The comparison with the exponent O(d χ(H)) of Chen and Lin, and the script `verify.py`.

The definition of degeneracy comes from the merged module `EvenPathPackings`. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/b4b0c52ba0d67451980f179d3174ae471f393aa5/results/sudakov-degenerate-ramsey/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.SudakovDegenerateRamsey` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
