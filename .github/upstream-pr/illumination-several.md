This extends the [illumination formalization](results/illumination-smooth-planar-products/PROOF.md) from one planar factor to any number of them.

**Depends on #3987.** This branch is stacked on it, so the diff includes its commits until #3987 is merged. Please merge #3987 first.

**What is proved** (`lean/Conjectures/IlluminationSeveral.lean`), for a `d`-dimensional convex body and `r` planar bodies

- `several_lower`: every illumination of the product has at least `(d+2)·2ʳ−1` directions.
- `several_lower_odd`: for odd `d` and `r ≥ 1`, at least `(2d+5)·2^(r−1)−1`.
- `several_upper`: for smooth factors, `(d+1+ε)·2ʳ−ε` directions suffice, where `ε` is 1 for even `d` and 2 for odd `d`.
- `illumination_smooth_several`: for smooth factors and even `d`, the least number is exactly `(d+2)·2ʳ−1`.

**Method**

The written argument: antipodal slicing iterated through the planar factors, and angle doubling applied to the signed moment vectors. Each selection step keeps a cyclic block of even co-size, which preserves the alternating parity needed for positive spanning.

**Not covered**

Narrow normal cones, parallelotope factors, the cubical projection theorem and the fractional rates. The result stays partial.

**Checks run locally**

- `scripts/verify_lean_target.py` on the four theorems: only `propext`, `Classical.choice`, `Quot.sound`, with stock-kernel replay.
- `check_readme_verification.py`, `check_lean_docs.py` and `build_site.py` pass.

No independent review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
