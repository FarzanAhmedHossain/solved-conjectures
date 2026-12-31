Formalizes the general theorem of [`results/gyarfas-tree-ramsey/PROOF.md`](https://github.com/1337isnot1337/solved-conjectures/blob/main/results/gyarfas-tree-ramsey/PROOF.md) (#1732). Status: **partial**.

`TreeChromaticRamsey.exists_weak_coloring`: a finite `r`-uniform hypergraph with `t` edge labels and no copy, in one label, of a hypertree with `k ≥ 2` edges and at most `b` shared vertices per edge has a weak vertex coloring with `1 + 32tb²k³` colors. Both the main case and the auxiliary graph case for small edges are proved.

The hypertree is stated as an ordering of its edges in which each later edge meets the union of the earlier ones in exactly one vertex. The equivalence with the incidence graph being a tree is not proved in the module.

Not covered: the `χ(T,t)` notation, the corollary with `k⁵`, and the bounded-depth theorem in `HEIGHT.md`. Where the Lean proof arranges steps differently from the note is listed in [`FORMALIZATION.md`](https://github.com/FarzanAhmedHossain/solved-conjectures/blob/claude/lean-tree-ramsey/results/gyarfas-tree-ramsey/FORMALIZATION.md). The status sentence in the companion receipt for this result is updated as well.

Searched every upstream branch for existing Lean and found none for this result.

Checks run locally: targeted gate (`propext`, `Classical.choice`, `Quot.sound` only, with kernel replay), README verification check, Lean docs check, site build. No independent review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
