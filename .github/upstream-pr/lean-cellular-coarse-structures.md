## Summary

Formalizes [Banakh–Protasov on cellular coarse structures](https://github.com/1337isnot1337/solved-conjectures/blob/ecf3a341fa693801565e3f113ba9d3e19ced2910/results/cellular-coarse-structures/README.md) in Lean. Status: partial.

**Proved**

- Problem 2.7: there is an inseparated cellular finitary coarse structure on ω, in ZFC.
- Problem 2.10: the least weight of an indiscrete, and of an inseparated, cellular locally finite coarse structure is 𝔟.
- Problem 2.9: a large cellular locally finite coarse structure gives a rapid ultrafilter.

The consistency statements are not formalized: the Cohen model for Problem 2.8, and Miller's theorem on Laver's model for Problem 2.9. No published theorem is assumed.

The statement map is in [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/ecf3a341fa693801565e3f113ba9d3e19ced2910/results/cellular-coarse-structures/FORMALIZATION.md).

## Checks

- `scripts/verify_lean_target.py --root Conjectures.CellularCoarseStructures`: strict source with warnings as errors, audit of every owned declaration and stock kernel replay passed.
- Only `propext`, `Classical.choice` and `Quot.sound` are used.
- `check_readme_verification.py` and `check_lean_docs.py` passed.
- The full `scripts/verify_lean.sh` package gate and the hosted math rendering check were not run locally.

## Search for existing Lean

Problem 2.10 for indiscrete structures already has a Lean proof without extra hypotheses: [`UnboundedCuts.proved`](https://github.com/DRMacIver/topology-by-example/blob/a3c2594ce168d7f808c1a55343069a0541da49ae/lean/TopologyByExample/OpenProblems/Resolved/UnboundedCuts.lean#L218) in topology-by-example. The proof here was written separately, reuses none of it and also treats inseparated structures. For Problem 2.7, the earlier formalization I found assumes the continuum hypothesis. I checked upstream main, `lean/`, that repository and a web search (a bounded search).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
