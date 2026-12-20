## Summary

Partial Lean formalization of the [Meyniel entry](results/meyniel-cop-number/). The integral and fractional two-turn [staging bounds](results/meyniel-cop-number/PROOF.md) are fully proved.

**Game model.** `CopsWin G R n c r` is the visible alternating game on a `SimpleGraph`. The cops at `c` move first, each staying put or moving to a neighbour. Capture means a cop is on the robber’s vertex after a cop turn. The robber then sees the new positions and stays or moves to a neighbour inside `R`.

The source’s guards are modelled by confining the robber to `R`. Within the two-turn horizon this matches the source’s rule: a robber who leaves `R` is caught by a guard on the next cop turn. The theorems do not construct the guards or count their cops. A robber who steps onto a cop counts as caught on the next turn, which makes the predicate at least as demanding as the usual rule. `not_copsWin_no_cops` rules out a trivial model.

- `capture_two_turns`: if every vertex of each $`R_i`$ is within distance two of $`z_i`$, then $`\sum_i\lfloor\sqrt{2\lvert R_i\rvert}\rfloor`$ cops have initial positions from which they capture within two cop turns, wherever the robber starts in $`R=\bigcup_iR_i`$. The parts need not be disjoint. `capture_two_turns_of_partition` restates it for a disjoint partition, as in the source.
- `capture_two_turns_fractional`: the fractional version, with $`\sum_i\lceil\sqrt{2M_i}\rceil`$ cops.
- `capture_two_turns_radius_two`: $`\lfloor\sqrt{2\lvert V\rvert}\rfloor`$ cops suffice on a graph of radius at most two.

The proof follows the written greedy static-cop argument, followed by a one-step response by the mobile cops.

**Not formalized:** the guard construction and setup phase, the side bound and the relocation claims in the same statement, the horizon extension, the mobile endgames and the obstruction notes. See [FORMALIZATION.md](results/meyniel-cop-number/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is a partial-results bullet, not in the ranked README table, so no emoji changes. The CONTENTS bullet, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`0f68c6610`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every open PR head through #2694 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
