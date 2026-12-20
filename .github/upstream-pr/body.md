## Summary

Partial Lean formalization of the [Gyárfás–Sumner entry](results/gyarfas-sumner-set-defined/). Its [theorem for arbitrary set-defined classes](results/gyarfas-sumner-set-defined/PROOF.md) is fully proved.

`gyarfas_sumner_set_defined`: for every $`d`$ and every finite acyclic `SimpleGraph` $`F`$, there is $`C`$ with the following property. Let $`G`$ be a finite graph and $`f`$ an injective map from its vertices to $`d`$-tuples of labels. Suppose that for distinct $`x,y`$, $`G`$-adjacency holds exactly when a fixed predicate $`P`$ holds of `crossEq (f x) (f y)` $`=\{(i,j):f(x)_i=f(y)_j\}`$. If $`G`$ has no induced copy of $`F`$ and is $`K_{w+1}`$-free, then $`G`$ is $`C\,w^{2^d-1}`$-colourable.
- `gyarfas_sumner_set_defined_chromaticNumber` states this with `chromaticNumber` and `cliqueNum`.
- `gyarfas_sumner_set_defined_directed` handles tests that combine both directions of the pattern.

The statement does not need $`d\ge1`$, a symmetric predicate, or labels without repeats, so it is at least as general as the written one. $`C`$ depends only on $`d`$ and $`F`$.

The whole argument is formalized:
- the diagonal-pattern colouring through a maximal disjoint family;
- the reduction from equality types to tuples with distinct labels;
- the closure operator and the potential induction;
- the rich-fibre layering;
- the tree embedding with forbidden-label sets and reconstruction functions.

The formal count of equality types is $`(2^d)^d`$ rather than $`d^d`$, which changes only the constant.

**Not formalized:** the edge-stable theorem, the line and sphere applications, the comb-or-ladder theorem and the caterpillar supplement. The README emoji therefore becomes 🟡. See [FORMALIZATION.md](results/gyarfas-sumner-set-defined/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The CONTENTS table cell becomes Partial with a scope link and the README emoji changes from ⬜ to 🟡. The landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`63769c628`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every open PR head through #2699 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
