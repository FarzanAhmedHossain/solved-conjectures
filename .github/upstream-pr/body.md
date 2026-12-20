## Summary

Partial Lean formalization of [Erdős–Galvin–Hajnal’s link-path partition problem](results/erdos-galvin-hajnal-link-path-partition/).

**Proved ([PROOF.md](results/erdos-galvin-hajnal-link-path-partition/PROOF.md)):**
- `pair_coloring_lemma`, with no hypothesis and for any vertex type: every 3-uniform hypergraph without the tight path $`T_4=\{xab,xbc,xcd\}`$ admits a three-bounded coloring of pairs in which every edge has two equally colored pairs. This is the new ZFC core of the result.
- `countablyColorable_of_rainbowR3` and `aleph1_arrow_T4_of_rainbowR`: from the rainbow partition statement, every $`T_4`$-free triple system on $`\omega_1`$ is countably colorable, which gives the positive relation $`\aleph_1\to(\aleph_1,T_4)^3`$.

The coloring produces the same color groups as the proof’s component and heavy-pair case analysis, but it is defined from local data (rich quadruples and edges) instead of adjacency components. The forbidden-path lemmas `rich_no_ext`, `rich_unique` and `two_heavy` carry the case analysis.

**Hypothesis:** `RainbowR`, the rainbow partition statement for finite-to-one colorings of $`[\omega_1]^2`$ (Todorčević; Abraham–Cummings–Smyth). It is a consistency statement and is used only in the derivation.

**Not formalized:** the consistency of the rainbow statement, EGH Corollary 10.6 (the negative relation under CH), the consistency of CH, and therefore the independence conclusion. The shadow transfer and the density companion are not covered. See [FORMALIZATION.md](results/erdos-galvin-hajnal-link-path-partition/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The README emoji changes from ⬜ to 🟡, and the CONTENTS row, the landing page, PROOF.md, REVIEW.md, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`3794f408c`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
