## Summary

Partial Lean formalization of [prescribed dice tournaments and recurring ties](results/jeffries-dice-tournaments/).

**Proved ([finite construction](results/jeffries-dice-tournaments/proof.md)), with no hypotheses:**
- `exists_dice_sign_pattern`: for all $`n,m`$ and every antisymmetric prescription $`\sigma(i,j,t)\in\{1,0,-1\}`$, there are $`n`$ fair dice with a common number of faces and positive integer labels whose margin at every roll count $`1\le t\le m`$ has sign $`\sigma(i,j,t)`$. A prescribed win has probability greater than one half.
- `exists_dice_exact_margins`: for all $`n,m`$ there is $`\varepsilon>0`$ such that every antisymmetric rational margin array bounded by $`\varepsilon`$ is realized exactly at every $`1\le t\le m`$, with all draw probabilities at most any prescribed $`\delta>0`$.

Dice are functions from `Fin F` to the naturals. Probabilities are normalized counts over pairs of roll sequences, so no measure theory is used. The proof follows the repository's construction: the triangular identity, the unique contributing event, involution cancellation, successive parameter solving, base-$`Q`$ digit encoding and $`L`$-fold refinement.

**Not formalized:** the recurrence theorem of `ties.md`, which says that infinitely many ties force symmetry. See [FORMALIZATION.md](results/jeffries-dice-tournaments/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The README emoji changes from ⬜ to 🟡. The CONTENTS row, the landing page, review.md, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`00e9b321f`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, including #2673 and #2674. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
