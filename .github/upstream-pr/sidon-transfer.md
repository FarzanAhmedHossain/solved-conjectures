This adds a partial Lean formalization to the [Erdős 153 result](results/erdos-153-sidon-gaps/TRANSFER.md): the triple-relation transfer theorem. The unrestricted problem stays open.

**What is proved** (`lean/Conjectures/SidonTransfer.lean`)

- `discrepancy`: inequality (1), bounding the proportion of integer labels in a short interval by `ρ + 4KJ(h+Δ)/n² + 2ηΛ + √β`.
- `le_meanSq`: inequality (2), the mean square gap is at least `log₂(1/(32U)) / (82 (KJ)²)`.
- `sidon_char_bound`: character-sum bound for a large Sidon set in a finite abelian group.
- `sidon_image`: the corollary for subsets of such a set mapped to integer Sidon sets with exact preservation of three-term sums, as an explicit finite inequality.

**Method**

The written argument, with the integral over the circle replaced by a finite counting identity: the triangular weight is a proportion of pairs with a given difference, so positivity follows from a sum of squares.

**Not covered**

The asymptotic forms of the corollary, the approximate and modular-target variants, the gap-tail construction and the exponential patterns.

**Existing Lean**

No formalization of this theorem was found. The formalization page lists what was searched, including other repositories with Lean on other parts of problem 153.

**Checks run locally**

- `scripts/verify_lean_target.py` on the four theorems: only `propext`, `Classical.choice`, `Quot.sound`, with stock-kernel replay.
- `check_readme_verification.py`, `check_lean_docs.py` and `build_site.py` pass.

No independent review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
