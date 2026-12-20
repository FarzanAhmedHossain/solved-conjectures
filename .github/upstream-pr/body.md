## Summary

Partial Lean formalization of the [Lê–Qiu order-ratio result](results/le-qiu-order-ratio/).

**Proved ([PROOF.md](results/le-qiu-order-ratio/PROOF.md)):**
- `le_g`, with no hypothesis: $`g(\mathbb{Z}/n\mathbb{Z})\ge\sqrt{n/3}-7n^{1/4}`$ for $`n\ge100000`$.
- `g_le`, from `KneserHypothesis`: $`g(\mathbb{Z}/n\mathbb{Z})\le\sqrt{n/3}+1`$ for $`n\ge3`$.
- `g_asymptotic` and `g_isBigO`, from `KneserHypothesis`: $`\lvert g(\mathbb{Z}/n\mathbb{Z})-\sqrt{n/3}\rvert\le7n^{1/4}`$ for $`n\ge100000`$.
- `wong_coppersmith`, with no hypothesis: the Wong–Coppersmith two-step diameter bound in any finite abelian group.

Strong order, weak order and `g` are defined as in the source: `g` is the supremum of the strong-to-weak ratio over subsets with both orders finite, and `ratioSet_finite` shows it is a maximum.

**Hypothesis:** `KneserHypothesis`, Kneser's addition theorem for nonempty subsets of $`\mathbb{Z}/n\mathbb{Z}`$. It is not in Mathlib and is used only for the bound on sets with three or more elements.

**Not formalized:** Rødseth's sharper diameter bound (replaced by a weaker explicit bound that suffices for the $`O(n^{1/4})`$ term), the classification from order ten onwards, the noncyclic comparison, the small orders and the finite check below 4,096. See [FORMALIZATION.md](results/le-qiu-order-ratio/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The README emoji changes from ⬜ to 🟡, and the CONTENTS row, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`d1f6b6026`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
