Partial Lean verification of the repository's result on [Tutte's 3-flow conjecture](https://github.com/1337isnot1337/solved-conjectures/blob/67b853cb72b0ff56d7032467ddeb713843411e11/results/tutte-three-flow/README.md). The conjecture remains open.

[`ThreeFlowRoutings.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/67b853cb72b0ff56d7032467ddeb713843411e11/lean/Conjectures/ThreeFlowRoutings.lean) proves:

- two edge-disjoint routings of one pairing of the odd vertices give a nowhere-zero integer 3-flow;
- the residual cut test for completing two routings with chosen terminal signs;
- the path-orientation lemma for paths of load two in a forest, by an Euler-orientation argument in place of the written midpoint argument;
- the girth obstruction to common routings.

The phase algorithms, forest transfer between components and the hardness note are not formalized. [Scope](https://github.com/1337isnot1337/solved-conjectures/blob/67b853cb72b0ff56d7032467ddeb713843411e11/results/tutte-three-flow/FORMALIZATION.md).

The target gate passes with warnings as errors, only `propext`, `Classical.choice` and `Quot.sound`, and stock-kernel replay. No independent review of the statements has been made. Relates to #375, which stays open.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
