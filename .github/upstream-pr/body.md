## Summary

Partial Lean formalization of [Plagne’s exact-order bound](results/plagne-exact-order/).

**Proved ([PROOF.md](results/plagne-exact-order/PROOF.md)), with no hypotheses:**
- `conjecture28_of_ge_48`: Plagne’s Conjecture 28 for every $`h\ge48`$. For $`n\ge3`$ and $`A\subseteq\mathbb{Z}/n\mathbb{Z}`$ with $`\lvert A\rvert\ge3`$, if $`A`$ generates exactly, covers the group within $`h`$ summands and is Vosperian, then $`N\cdot A`$ is periodic and each of its elements has at least two representations, where $`N=h(h+1)/2+1`$.
- `kneser_general`: Kneser’s addition theorem for nonempty finite subsets of any abelian group, following DeVos’s induction. `kneserHypothesis_holds` specializes it to $`\mathbb{Z}/n\mathbb{Z}`$.

The exact-generation hypothesis is not needed when $`h\ge48`$, so the proved theorem is slightly stronger than the conjecture in that range.

**Not formalized:** Conjecture 28 for $`7\le h\le47`$ (the `verify.py` enumeration) and for $`3\le h\le6`$ (Plagne’s own results), and the transfer to Conjecture 2. See [FORMALIZATION.md](results/plagne-exact-order/FORMALIZATION.md).

**Note:** `kneser_general` could also discharge the `KneserHypothesis` assumed in #2649 (Lê–Qiu), which is a separate PR.

## Checks

- `lake build` of the module succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The README emoji changes from ⬜ to 🟡, and the CONTENTS row, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`d1f6b6026`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
