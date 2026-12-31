Formalizes the cut criterion of [`results/cameron-clow-path-perfect-cut/TRACEABILITY-CUT.md`](https://github.com/1337isnot1337/solved-conjectures/blob/main/results/cameron-clow-path-perfect-cut/TRACEABILITY-CUT.md) for independence number at least five (#1794). Status: **partial**.

`PathPerfectThreeIsolates.spanning_path_tfae`: for a finite vertex-critical graph with no induced `P₃ + 3P₁` and a maximum independent set `I` with `|I| ≥ 5`, these are equivalent:

- there is a spanning path;
- deleting any vertex set `S` leaves at most `|S| + 1` components;
- at least `|I| - 1` vertices have two or more neighbors in `I`.

The branch decomposition, the longest-cycle argument and the clique-coloring steps are all proved; no published result is assumed.

Not covered: independence number at most four (which uses a theorem of Jedličková and Kratochvíl), the ten-color bound and so path-perfectness, and the forced-forest note. Differences from the written proof are listed in [`FORMALIZATION.md`](https://github.com/FarzanAhmedHossain/solved-conjectures/blob/claude/lean-path-cut/results/cameron-clow-path-perfect-cut/FORMALIZATION.md). The "no Lean" sentences in the result's README and audit are updated to match.

Searched every upstream branch for existing Lean and found none for this result.

Checks run locally: targeted gate (`propext`, `Classical.choice`, `Quot.sound` only, with kernel replay), README verification check, Lean docs check, site build. No independent review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
