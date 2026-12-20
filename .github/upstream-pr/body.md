## Summary

Partial Lean formalization of the [Bermond–Thomassen entry](results/bermond-thomassen-digons/). All three statements of its [main proof](results/bermond-thomassen-digons/PROOF.md) are proved with no hypotheses.

A digraph is an irreflexive decidable relation on a `Fintype`, so opposite arcs are allowed. Write $`d=2k-1`$ (hypothesis `d + 1 = 2 * k`) and let the order be $`d+r`$.

- `digon_packing`: if every out-degree is at least $`d`$ and $`r(r-1)\lt2d`$, there are $`k`$ pairwise vertex-disjoint digons.
- `digon_range_sharp`: for every $`r`$ with $`r(r-1)\ge2d`$ there is a digraph with these degree and order parameters and no $`k`$ disjoint digons. It is the written construction: a bidirected clique, a transitive tournament and a capacity assignment.
- `triangle_rescue`: if $`d\ge9`$ and $`r(r-1)\lt4d-6`$, there are either $`k`$ disjoint digons or one directed triangle and $`k-1`$ digons, all vertex-disjoint.

The written proof uses the Tutte–Berge formula, and here it is not assumed. `exists_barrier` adds universal vertices to the digon graph and applies Mathlib's `SimpleGraph.exists_isTutteViolator`. Part 2 takes two shorter routes than the written text, both recorded in FORMALIZATION.md. The triangle step is a direct count, so no Cauchy–Schwarz step is needed. The final matching reuses the barrier lemma instead of averaging over random matchings.

**Not formalized:** the roughly 55 companion notes in this directory and the unrestricted conjecture. See [FORMALIZATION.md](results/bermond-thomassen-digons/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is a partial-results bullet, not in the ranked README table, so no emoji changes. The CONTENTS bullet, the landing page, PROOF.md's status line, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`0f68c6610`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every open PR head through #2692 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
