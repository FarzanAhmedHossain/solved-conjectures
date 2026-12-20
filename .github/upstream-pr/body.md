## Summary

Partial Lean formalization of [Erdős–Galvin–Hajnal’s Shelah-graph avoidance problem](results/erdos-galvin-hajnal-shelah-graph-avoidance/).

**Proved ([PROOF.md](results/erdos-galvin-hajnal-shelah-graph-avoidance/PROOF.md) §1–§2), with no hypotheses:**
- `exists_shelahFree_aleph1Chromatic_iff`: a Shelah-free $`\aleph_1`$-chromatic graph on $`\omega_1`$ exists if and only if an uncountably chromatic graph of Hajnal–Máté type on $`\omega_1`$ exists.
- `shelahFree_iff` and `isHajnalMateType_iff_finiteBelow`: the reformulations used in the argument.
- `shelahFree_aleph1Chromatic_of_hajnalMate` and `no_shelahFree_aleph1Chromatic_of_hajnalMate_colorable`: the two directions. The second covers the transfer: if every Hajnal–Máté-type graph is countably colorable, then so is every Shelah-free graph.

`Omega1` is `(Cardinal.aleph 1).ord.ToType`. The proof uses a strictly increasing closure sequence in place of the continuous club enumeration. Continuity is not needed for the slot decomposition.

**Not formalized:** the model theorems (EGH Theorem 6.6 under $`V=L`$, and the Avraham–Devlin–Shelah model), and therefore the independence conclusion. See [FORMALIZATION.md](results/erdos-galvin-hajnal-shelah-graph-avoidance/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The README emoji changes from ⬜ to 🟡, and the CONTENTS row, the landing page, REVIEW.md, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`3794f408c`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
