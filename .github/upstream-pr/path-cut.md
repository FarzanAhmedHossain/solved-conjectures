Formalizes the cut criterion of [`TRACEABILITY-CUT.md`](https://github.com/1337isnot1337/solved-conjectures/blob/main/results/cameron-clow-path-perfect-cut/TRACEABILITY-CUT.md) and the ten-color range of [`TEN-COLORS.md`](https://github.com/1337isnot1337/solved-conjectures/blob/main/results/cameron-clow-path-perfect-cut/TEN-COLORS.md), both for independence number at least five (#1794). Status: **partial**.

Let `G` be a finite vertex-critical graph with no induced `P₃ + 3P₁` and `I` a maximum independent set with `|I| ≥ 5`.

- `spanning_path_tfae`: a spanning path exists, iff deleting any `S` leaves at most `|S| + 1` components, iff at least `|I| - 1` vertices have two or more neighbors in `I`.
- `exists_spanning_path_of_le_nine`: if `G` cannot be colored with `K ≤ 9` colors, it has a spanning path. So vertex-critical graphs in the class of chromatic number at most ten are traceable.
- `Forest.strict_hall` and `Forest.two_open`: the strict Hall inequality and the two unprotected roots of [`OMISSION-FOREST.md`](https://github.com/1337isnot1337/solved-conjectures/blob/main/results/cameron-clow-path-perfect-cut/OMISSION-FOREST.md).

No published result is assumed.

Not covered: independence number at most four (which uses a theorem of Jedličková and Kratochvíl), and hence path-perfectness of every graph in the class through ten colors.

Worth a reviewer's attention:

- The Lean proof does not choose an inclusion-minimal cut; the vertices with two or more neighbors in `I` serve as the cut.
- It does not formalize the general capacity bound `q + a ≤ t - 1`. The ten-color proof avoids it: where the note uses it, a branch with no unmarked exception takes a second moved connector.
- `spanning_path_tfae`'s main direction is one long proof with a raised heartbeat limit.

Other differences are listed in [`FORMALIZATION.md`](https://github.com/FarzanAhmedHossain/solved-conjectures/blob/claude/lean-path-cut/results/cameron-clow-path-perfect-cut/FORMALIZATION.md).

Checks run locally: targeted gate (`propext`, `Classical.choice`, `Quot.sound` only, with kernel replay), README verification check, Lean docs check, site build. No independent review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
