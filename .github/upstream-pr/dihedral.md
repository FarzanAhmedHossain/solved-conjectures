## Summary

Partial Lean verification of the repository's result on [maximum displacement under rotation and reversal](https://github.com/1337isnot1337/solved-conjectures/blob/ff48ad681f00624182dc5f4b1430162f73f70f0f/results/erdos-linial-moran-dihedral-displacement/README.md). It checks the matching construction of Section 8, the part which gives the lower bound on the last exceptional length.

[`DihedralDisplacement.radius_eq`](https://github.com/1337isnot1337/solved-conjectures/blob/ff48ad681f00624182dc5f4b1430162f73f70f0f/lean/Conjectures/DihedralDisplacement.lean): let `t ≥ 2`, `M = t(t+1)/2 - 1 + 2t` and `k ≥ M²`. For `k(k-1) ≤ n ≤ k(k-1) + 2t - 2`, the worst displacement is `n - k` both for rotations alone and with reversal.

The definitions of the two radii repeat those of the mission file for this problem.

## Not covered

The upper bound of Sections 4 to 7, the asymptotic form of the threshold, the exceptional count, the small-`k` constructions and the algorithm. Neither statement of the Prove2Me threshold mission is proved. Full scope: [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/ff48ad681f00624182dc5f4b1430162f73f70f0f/results/erdos-linial-moran-dihedral-displacement/FORMALIZATION.md).

## Checks

- `scripts/verify_lean_target.py` passes on `radius_eq`, `cyclicRadius_le` and `dihedralRadius_le_cyclicRadius`: warnings as errors, standard axioms only, stock-kernel replay.
- The README verification and Lean documentation checks pass locally.
- The CI planner reports delta mode for this branch.
- **No independent review** of the statements has been made.

## Duplicate check

No Lean proof of this result was found in `lean/`, `integrations/`, `research` or the other branches; the mission files are statements ending in `sorry`. An issue and PR search found no competing claim.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
