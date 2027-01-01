This adds a Lean proof of the theorem in [the matching certificate proof](https://github.com/1337isnot1337/solved-conjectures/blob/4399e56a3ed22172908fafc8de7a21d0f16ace39/results/behzad-vizing-total-coloring/PROOF.md), a partial result on the Behzad–Vizing total colouring conjecture. The conjecture remains open.

**Statement.** Let `Y` be an independent set in a finite simple graph with degrees at most `d`, whose complement induces maximum degree at most 2. If one edge can be chosen on each odd cycle of that induced graph so that Hall's condition holds for the vertices of `Y` of degree `d`, away from the chosen ends, then there is a total colouring with `d + 2` colours. No condition is needed when the induced graph is bipartite.

The [formalization scope](https://github.com/1337isnot1337/solved-conjectures/blob/4399e56a3ed22172908fafc8de7a21d0f16ace39/results/behzad-vizing-total-coloring/FORMALIZATION.md) lists how the choice of edges is stated, where the Lean proof differs from the written one, and what is not formalized (the `2ℓ` surplus reduction, the rank criterion and the other notes in the folder).

**Checks.** `verify_lean_target.py` passes on the module (`propext`, `Classical.choice`, `Quot.sound`; stock-kernel replay), as do the two documentation checks. No `sorry`, custom axioms or `native_decide`. I found no existing Lean or open pull request for this theorem.

**No independent review** of the statements.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
