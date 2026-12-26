## Summary

Formalizes in Lean the written results on the [Conforti–Cornuéjols replication conjecture in rank three](https://github.com/1337isnot1337/solved-conjectures/tree/4678b82ea8f6d792cda85e65ba3298cd406c0e83/results/conforti-cornuejols-rank-three). The status is **partial**, and the results are **conditional** on one published theorem. The conjecture stays open.

**Assumption:** that the packing property implies idealness (from Lehman's theorem; see Cornuéjols, Guenin and Margot) is not formalized. It is the explicit hypothesis `PackingImpliesIdeal V`, not an axiom. Idealness is stated in its linear-programming dual form at integer capacities; the equivalence with integrality of the covering polyhedron is not checked in Lean.

For clutters with edges of size at most three that have the packing property:

- `exists_witness_of_not_mfmc`: a failure of the max-flow min-cut property yields a linear family of triples with the listed parity, covering and fractional-packing properties.
- `mfmc_of_triple_cover`, `mfmc_of_link_matching_le_three` and `mfmc_of_card_le_fifteen`: the property holds if some three vertices meet every triple, if every link has matching number at most three, or if there are at most fifteen vertices.
- `IsWitness.bounds` (no assumption needed): such a witness needs at least sixteen vertices, with bounded capacities.

**What is not covered:** the idealness theorem, rank three without one of the three conditions, larger rank, and the written page's remarks on literature and priority. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/4678b82ea8f6d792cda85e65ba3298cd406c0e83/results/conforti-cornuejols-rank-three/FORMALIZATION.md), which also lists two small differences from the written proof. No gap turned up in the written argument.

## Checks

- `lake build Conjectures.ConfortiCornuejolsRankThree` succeeds under the default lakefile (`-M4500`), about 2,200 lines, with narrow imports.
- The five audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ConfortiCornuejolsRankThree` with those theorems required, passes: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the landing page, the proof page's verification sentence, the verification guide, the written-status note and `HISTORY.md` are updated. The entry is not in the README results table. The README, Markdown, site and math checks on the changed pages pass locally.
- An agent reviewed the definitions and hypothesis adversarially against the written proof, without running Lean. It found the hypothesis correct and the theorems faithful and non-vacuous, with attribution fixes that are applied. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, the open pull requests, `lean/`, `integrations/`, Mathlib and, by one web search, public Lean projects. No Lean proof of these results turned up.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
