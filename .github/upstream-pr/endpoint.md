Partial Lean verification of [Lovász's Hamiltonian path conjecture: alternating endpoint lifts](https://github.com/1337isnot1337/solved-conjectures/blob/689e380d6fccbaf237fdcacaa172f747d343a324/results/lovasz-alternating-endpoint-lifts/README.md). The conjecture itself remains open.

[`EndpointLifts.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/689e380d6fccbaf237fdcacaa172f747d343a324/lean/Conjectures/EndpointLifts.lean) proves the theorems of the written proof:

- the endpoint transfer for Hamilton paths and cycles;
- the colour-preserving subgroup extension and both seeds;
- the abelian and elementary abelian consequences;
- the common-step, one-involution and index-two path transfers, with the directed Holsztyński–Strube path;
- the cyclic criterion.

The examples and the later notes in the result folder are not formalized. [Scope](https://github.com/1337isnot1337/solved-conjectures/blob/689e380d6fccbaf237fdcacaa172f747d343a324/results/lovasz-alternating-endpoint-lifts/FORMALIZATION.md).

The target gate passes with warnings as errors, only `propext`, `Classical.choice` and `Quot.sound`, and stock-kernel replay. No independent review of the statements has been made. Relates to #2007, which stays open.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
