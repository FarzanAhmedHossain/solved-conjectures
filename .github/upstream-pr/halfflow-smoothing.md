This adds the boundary criterion, the hexagon rule and even-cycle smoothing to the Lean coverage of the [prescribed-factor half-flow result](results/tutte-five-flow-short-cycle-factors/PROOF.md). It builds on the pentagon criterion merged in #3947.

**What is proved** (`lean/Conjectures/HalfFlowFactors.lean`)

- `exists_cycle_flow`: boundary values extend round one factor cycle exactly when their total is zero and the prefix sums lie in a window of width six.
- `Factor.compatible_iff`: the same test on every cycle decides compatibility for factors with cycles of any lengths.
- `Factor.compatible_iff_rule`: the exact local rules for factors made of pentagons and hexagons.
- `Factor.compatible_of_smoothing`: pentagons and even cycles of any lengths. If the ends of every smoothed strand can be coloured differently, a compatible pair exists.

**Method**

The smoothing theorem reduces to `PentagonHalfFlows.halfFlow_of_bipartite` on the pentagons. The strands are followed through two partial matchings, which also gives the signs along each strand and on closed strands.

**Not covered**

The Hall slot test, the conditional converse of smoothing, the integrality obstruction, the pair thresholds and the odd-cycle routing theorem. The result stays partial and Tutte's 5-flow conjecture is open.

**Checks run locally**

- `scripts/verify_lean_target.py` on the four theorems: only `propext`, `Classical.choice`, `Quot.sound`, with stock-kernel replay.
- `check_readme_verification.py`, `check_lean_docs.py` and `build_site.py` pass.

No independent review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
