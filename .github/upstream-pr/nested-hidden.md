This adds a partial Lean formalization to the [random-order matching result](results/random-order-online-matching/policy.md): the optimal policy for nested hidden sets.

**What is proved** (`lean/Conjectures/NestedHiddenPolicy.lean`)

- `greedy_optimal`: for any set of type assignments closed under relabelling, any request sequence and any history-dependent policy, matching a free neighbor of largest cap gives at least as many matches in expectation.
- `play_le_value`: no policy exceeds the Bellman value.

**Method**

Induction on the number of requests, following the written proof. Values are kept unnormalized, which avoids conditional probabilities, and the comparison splits the weight by the type of the higher-capped label.

**Not covered**

The 0.8169 upper bound, its certificates, the bounded-degree and information extension and the perfect-matching theorem. Randomized policies and random schedules are not stated separately. The result stays partial.

**Checks run locally**

- `scripts/verify_lean_target.py` on both theorems: only `propext`, `Classical.choice`, `Quot.sound`, with stock-kernel replay.
- `check_readme_verification.py`, `check_lean_docs.py` and `build_site.py` pass.

No independent review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
