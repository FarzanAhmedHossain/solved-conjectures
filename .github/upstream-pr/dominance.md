Formalizes inequality (1) of [`results/gdn-powers/DOMINANCE.md`](https://github.com/1337isnot1337/solved-conjectures/blob/main/results/gdn-powers/DOMINANCE.md) (Question 4.7, #1587). Status: **partial**.

`DiagonallyDominantPowers.dominant_power_resolvent_nonneg`: for a real nonnegative matrix `A` of order `n ≥ 2` and a positive vector `s` with `∑ j ≠ i, A i j * s j ≤ A i i * s i` in every row, every entry of `A ^ (2 * n - 3) * (A + u • 1)⁻¹` is nonnegative for every `u > 0`.

Not covered: limits of such matrices, the sharp threshold `2n - 4`, and the other arguments in that folder. Where the Lean proof arranges steps differently from the note is listed in [`FORMALIZATION.md`](https://github.com/FarzanAhmedHossain/solved-conjectures/blob/claude/lean-gdn-dominance/results/gdn-powers/FORMALIZATION.md).

Searched every upstream branch for existing Lean and found none for this result.

Checks run locally: targeted gate (`propext`, `Classical.choice`, `Quot.sound` only, with kernel replay), README verification check, Lean docs check, site build. No independent review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
