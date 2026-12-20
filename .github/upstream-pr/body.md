## Summary

Partial Lean formalization of [Erdős–Galvin–Hajnal’s repeated-pair partition problem](results/erdos-galvin-hajnal-repeated-pair-partition/).

**Positive direction ([PROOF.md](results/erdos-galvin-hajnal-repeated-pair-partition/PROOF.md)):** `positive_direction` and `pairRainbow_implies_arrowT6`. From `PairRainbow`, every triple system on $`\omega_1`$ with no uncountable independent set contains $`T_6=\{abc,abd,cde,aef\}`$, which gives $`\aleph_1\to(\aleph_1,T_6)^3`$. `PairRainbow` says that every two-bounded pair coloring has an uncountable rainbow set. The proof replaces the continuous closure chain with an equivalent Zorn maximality argument (`exists_good_uncountable`). The rest follows the written argument: `Z_countable`, the two-bounded apex-pair coloring and `indep_of_rainbow`.

**Negative model, combinatorial core ([NEGATIVE-MODEL.md](results/erdos-galvin-hajnal-repeated-pair-partition/NEGATIVE-MODEL.md)), with no hypotheses:**
- Free amalgamation of any finite number of conditions keeps the canonical property and omits $`T_5`$ (Pasch) and $`T_6`$. These are `Amalgam.canonical`, `Amalgam.noT5` and `Amalgam.noT6`, proved by the written argument rather than the Python enumeration.
- `marked_triple`: the new triple can be added in every case of the written analysis.
- `delta_system`: the Δ-system lemma for finite sets, proved.
- `omega1_knaster`, `omega1_ccc` and `omega1_density`: Knaster (in a stronger finite-subfamily form), ccc and the density step for the poset on $`\omega_1`$.

**Hypothesis:** `PairRainbow Omega1`, the two-bounded pair-rainbow relation (Todorčević; Abraham–Cummings–Smyth). It is a consistency statement.

**Not formalized:** forcing metatheory (generic extensions, preservation of $`\omega_1`$ by ccc, CH preservation), the consistency of the rainbow relation, and therefore the independence conclusion. The triple-density bound, the size count of the poset and the labelled-layer variant are also not covered. See [FORMALIZATION.md](results/erdos-galvin-hajnal-repeated-pair-partition/FORMALIZATION.md).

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
