## Summary

Formalizes part of the [exact maxima for common edge decompositions of graphs](https://github.com/1337isnot1337/solved-conjectures/blob/d63b370a67494670c756ee64fdcbae267f4c12cf/results/chung-erdos-graham-ulam-decompositions/README.md) in Lean. Status: partial.

**Proved**

- For every k ≥ 3 and n ≥ max(20, k), some k graphs with a common number of edges need exactly ⌊(3n − 1 − √(n − 1))/4⌋ parts.
- For n ≥ 20 the graphs with n − 1 edges together need exactly that many.
- No family needs more when its graphs have at most n − 3 + j edges, where j is the largest number of odd components at n − 1 edges and is about n/2.
- For n ≥ 4 some two graphs need at least ⌊(2n − 1)/3⌋ parts.

Not formalized: the upper bound for two graphs (Sections 3 and 4) and the upper bound for edge counts above n − 3 + j (Sections 7 to 9).

The statements use the definitions of the existing Prove2Me formalization goal. The statement map is in [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/d63b370a67494670c756ee64fdcbae267f4c12cf/results/chung-erdos-graham-ulam-decompositions/FORMALIZATION.md).

## Checks

- `scripts/verify_lean_target.py --root Conjectures.UlamDecompositions`: strict source with warnings as errors, audit of every owned declaration and stock kernel replay passed.
- Only `propext`, `Classical.choice` and `Quot.sound` are used.
- `check_readme_verification.py` and `check_lean_docs.py` passed.
- The full `scripts/verify_lean.sh` package gate and the hosted math rendering check were not run locally.

This branch, #3934 and #3935 each start from main and update the Lean count line, `HISTORY.md` and the module lists. Those need reconciling as they are merged. With all three, the count line should read 110 partial and 57 none.

## Search for existing Lean

I searched upstream `lean/`, `integrations/mission-proofs/` and [topology-by-example](https://github.com/DRMacIver/topology-by-example) and found no proof. The Prove2Me goal for this result has a proof placeholder. This was a bounded search.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
