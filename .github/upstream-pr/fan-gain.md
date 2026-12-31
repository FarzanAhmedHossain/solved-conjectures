This adds a Lean proof of the gain statement of the [five-list fan theorem](https://github.com/1337isnot1337/solved-conjectures/blob/main/results/erdos-167-fan-gain/five.md). Only the obstruction side of this result had Lean so far.

`FanGainFiveLists.five_lists_or_four_shared_edges`: let the base graph be triangle-free and fix a maximum packing. If every vertex has at most five colors, or at most four colored edges whose end lists share two colors, then some maximum packing on the same edges has a set `T` of vertices of positive degree in `D` with `|D| + |E(B[T])| ≤ ∑ x ∈ T, d x`.

The definitions and the conclusion follow the `jandhyala-six-lists` mission statement. That six-list statement is **not** proved here, and neither is the resulting triangle cover bound.

**Checks.** The module builds under the pinned toolchain. The targeted gate reports only `propext`, `Classical.choice` and `Quot.sound` and replays it in the kernel. The documentation checks and a local site build pass. Hosted checks are pending. No independent review.

**Existing work.** We searched every branch and the pull requests. We found the mission statements and Jaaaayden's external proof of the 46-color obstruction, and no Lean for the positive results. Details are in [`FORMALIZATION.md`](https://github.com/FarzanAhmedHossain/solved-conjectures/blob/claude/lean-fan-gain-five/results/erdos-167-fan-gain/FORMALIZATION.md).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
