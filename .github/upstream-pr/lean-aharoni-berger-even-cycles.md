## Summary

Proves in Lean one case of the [two-pattern cycle-block theorem](https://github.com/1337isnot1337/solved-conjectures/tree/1b2bc35b61f157ffebe73c18674cd61754e885f0/results/aharoni-berger-cycle-blocks) for the Aharoni–Berger conjecture: the case where the support is a disjoint union of even cycles. The entry had no Lean work before. The status is **partial**, and the conjecture stays open.

As in the written theorem, each of the $`n`$ colours offers on every cycle either a whole alternating pattern or nothing. Cycles have length at least four.

- `rainbow_matching_of_card`: if every colour has at least $`n+1`$ edges, there is a full rainbow matching. `rainbow_matching` states the same with sizes given by the half-lengths of the offered cycles.
- `local_packing`: any $`m-1`$ or fewer colours can be packed on one cycle of length $`2m`$, whatever pattern each asks for.
- `matching_apart`: the edges of one colour form a matching.
- `pattern_perfect` and `edgeSet_eq_patterns`: the two patterns are perfect matchings of `SimpleGraph.cycleGraph (2 * m)` and give exactly its edges.

**Proof:** as in the written page: reduce saturated cycles, use a counting bound for Hall's condition, apply capacitated Hall, then pack locally.

**What is not covered:** forest parts and attached trees, and so the leaf deletion step; arbitrary matchings on the cycles that are not whole patterns; the algorithm, the sharpness example, and the other pages in the result folder. See the new page [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1b2bc35b61f157ffebe73c18674cd61754e885f0/results/aharoni-berger-cycle-blocks/FORMALIZATION.md).

## Checks

- `lake build Conjectures.AharoniBergerCyclePacking` succeeds under the default lakefile (`-M4500`), about 570 lines, with narrow imports.
- The four audited theorems depend only on the standard axioms `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.AharoniBergerCyclePacking` with those theorems required, passes: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `docs/lean-status.md` gets a summary row, and `STATUS_LABEL_SLUGS` in `scripts/build_site.py` gets the matching label. `CONTENTS.md`, the landing page, the verification guide and `HISTORY.md` are updated. The entry is not in the README results table. The Markdown checks, the site build and site check pass on the current base; the script tests and the math check on the changed pages passed before the last update of the branch from `main`.
- An agent reviewed the formalization adversarially against the written proof, including that the model assumes whole patterns as the written theorem does. It found no defect and suggested wording fixes and the `matching_apart` lemma, which are applied. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, the open pull requests, `lean/`, `integrations/` and, by one web search, public Lean projects. No Lean proof covering this case turned up.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
