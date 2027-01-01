Lean proof of the splice criterion in `results/hajos-cycle-decomposition/PROOF.md`.

**What is proved**
- `isCycle_substitute`: replacing every edge of a multigraph cycle by a path, with the paths meeting only at images of its vertices, gives a cycle.
- `splice`: from bounded cycle decompositions of the apex graph and of the reduced `Y` side, edge-disjoint routes for the unmarked pairs, disjoint `X` paths inside each reduced cycle and the weight inequality, it builds a decomposition of the whole graph within the bound.
- `weights_of_one_omission`, `weight_glued`, `weight_apex`: the weight inequality in the one-omission case and the two weight identities.

**What is not proved**
The two smaller decompositions and the routes are hypotheses. The induction step (evenness and smaller weight), the flow certificates, the global and next-to-minimum cut results, the two-block analysis and the conjecture itself are not formalized. The result is marked partial.

`research/hajos-cycle-decomposition/TwoOmissions.lean` covers a different part (path selection and counting for two omissions) and is not reused.

**Checks run locally**
`scripts/verify_lean_target.py` on `Conjectures.HajosSplicing` passed (strict source, owned declarations, kernel replay). README, Lean documentation and site builds passed.

No independent review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
