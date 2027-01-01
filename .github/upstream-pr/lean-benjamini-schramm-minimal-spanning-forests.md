## Summary

Formalizes the written [counterexample to a conjecture of Benjamini and Schramm](https://github.com/1337isnot1337/solved-conjectures/tree/d84683922482f9fb9e117d5508e7c5ddc3aada48/results/benjamini-schramm-minimal-spanning-forests) from 1998, Conjecture 11.18 in the book of Lyons and Peres. The status is **complete** (✅): no published theorem is assumed.

**Proved**

- There is an infinite, nonamenable Cayley graph with 1/2 ≤ p_u < 3/5 that almost surely has exactly one infinite cluster at p_u, while its free minimal spanning forest is almost surely disconnected.
- So the conjecture is false as stated, for quasi-transitive nonamenable graphs with p_u < 1.
- The construction works for every finite group B with at least 200 elements. The written proof only says that B is large.
- The consequence for Question 11.31 of the book: the absence of an invariant random spanning tree does not imply several infinite clusters at p_u.
- No graph on a countable group containing F₂ × ℤ that is locally finite and invariant under translations has an invariant random spanning tree.

**Differences from the text**

- The theorems on treeable equivalence relations are replaced by a direct argument with the paradoxical decomposition of the free group.
- In Proposition 5, a counting argument replaces the mass transport principle.

**Not covered**

- The theorem of Lyons, Peres and Schramm for the other direction, and the example of Hutchcroft and Pan with p_u = 1. The argument uses neither.
- The Python check.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/d84683922482f9fb9e117d5508e7c5ddc3aada48/results/benjamini-schramm-minimal-spanning-forests/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.MinimalSpanningForests` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
