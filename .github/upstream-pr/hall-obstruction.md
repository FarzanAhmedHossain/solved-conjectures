This adds a partial Lean formalization to the [real van der Waerden radius result](results/real-van-der-waerden-radius/hall-bound.md): the Hall obstruction, which is the upper bound on the radius.

**What is proved** (`lean/Conjectures/HallObstruction.lean`), for `n ≥ 3`

- `radiusSq_le_distSq`: a real matrix with unit line sums and no permutation in its support is at squared Frobenius distance at least `1 + n/(⌊(n−1)/2⌋·⌈(n−1)/2⌉)` from the constant matrix.
- `exists_obstructed`: some such matrix attains it.
- `exists_small_permanent`: strictly inside that distance there is a unit-line-sum matrix with permanent below `n!/nⁿ`.
- `radius_lt`: so every radius on which the bound holds is strictly smaller.
- `radiusSq_odd`, `radiusSq_even`: the closed forms `((n+1)/(n−1))²` and `(n+2)/(n−2)`.

**Method**

The written argument: Hall's theorem gives a zero rectangle, and Cauchy–Schwarz on the four blocks bounds the distance. Sharpness uses the block-constant matrix, and continuity gives the permanent statement.

**Not covered**

The entry-bounded lower bound, its certificate, the asymptotics inside the closest segment and the rank-two and diffuse-limit results. The result stays partial.

**Checks run locally**

- `scripts/verify_lean_target.py` on the six theorems: only `propext`, `Classical.choice`, `Quot.sound`, with stock-kernel replay.
- `check_readme_verification.py`, `check_lean_docs.py` and `build_site.py` pass.

No independent review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
