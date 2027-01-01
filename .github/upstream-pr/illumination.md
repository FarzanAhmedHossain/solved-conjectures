This adds a partial Lean formalization to the [illumination result](results/illumination-smooth-planar-products/PROOF.md): the product theorem with one planar factor.

**What is proved** (`lean/Conjectures/IlluminationPlanar.lean`), for a `d`-dimensional convex body `A` and a planar body `B`

- `planar_lower`: every illumination of `A × B` has at least `2d+3` directions.
- `planar_lower_odd`: at least `2d+4` when `d` is odd.
- `illumination_smooth_planar`: for smooth `A` and `B`, the least number is exactly `2d+3` (`d` even) or `2d+4` (`d` odd).
- `card_prod_ge`: the antipodal slicing bound for a general second factor.

**Method**

The written argument: support points for the lower bounds, cyclic ordering of the planar projections and alternating determinants for the parity gain, and signed moment vectors over equally spaced planar directions for the construction, with Lagrange interpolation for positive spanning.

**Not covered**

Several planar factors (including the angle-doubling construction), narrow normal cones, parallelotope factors, the cubical projection theorem and the fractional rates. The result stays partial.

**Checks run locally**

- `scripts/verify_lean_target.py` on the four theorems: only `propext`, `Classical.choice`, `Quot.sound`, with stock-kernel replay (run before a final line wrap; the module rebuilt cleanly afterwards).
- `check_readme_verification.py`, `check_lean_docs.py` and `build_site.py` pass.

No independent review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
