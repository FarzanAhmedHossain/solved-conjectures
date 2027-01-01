## Summary

Formalizes the [balanced single-sink interface theorem for Woodall’s conjecture](https://github.com/1337isnot1337/solved-conjectures/blob/1a128bb13c416d71449ca435311553b609478540/results/woodall-balanced-sink-interfaces/README.md) in Lean. Status: partial.

**Proved**

- Every directed cut of a capped piece is, arc for arc, a directed cut of the whole digraph.
- If each capped piece has k disjoint dijoins, so does the whole weakly connected digraph.

Parallel arcs are allowed. Not formalized: planarity of the capped pieces, and the family of unbounded discrepancy.

The statement map is in [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1a128bb13c416d71449ca435311553b609478540/results/woodall-balanced-sink-interfaces/FORMALIZATION.md).

## Checks

- `scripts/verify_lean_target.py --root Conjectures.WoodallSinkInterfaces`: strict source with warnings as errors, audit of every owned declaration and stock kernel replay passed.
- Only `propext`, `Classical.choice` and `Quot.sound` are used.
- `check_readme_verification.py` and `check_lean_docs.py` passed.
- The full `scripts/verify_lean.sh` package gate and the hosted math rendering check were not run locally.

This result has no ranked README row, so the Lean count line is unchanged. `HISTORY.md` and the module lists overlap with #3934, #3935 and #3936 and need reconciling as they are merged.

## Search for existing Lean

I searched upstream `lean/`, `integrations/mission-proofs/` and [topology-by-example](https://github.com/DRMacIver/topology-by-example) for dijoin results and found none. This was a bounded search.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
