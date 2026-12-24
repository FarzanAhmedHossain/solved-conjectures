## Summary

A Lean formalization of one component of the [path-pairable planar graphs result](https://github.com/1337isnot1337/solved-conjectures/tree/c95f26569b0da93c6edbb09e8c31f280cf2cc4f9/results/planar-path-pairable-degree): the four-vertex routing fact of Section 3. Namespace `PlanarPathPairableFourRouting`:

- `four_vertex_routing`: for supply and demand multigraphs S and D on four vertices (symmetric, zero diagonal), if every cut has at least as much supply as demand and every vertex has even combined degree, then there is a list of simple paths such that exactly D(a,b) paths join each pair a < b and each edge {u,v} is used at most S(u,v) times in total.

The proof is a new induction on total demand. A one-step lemma (`coreStep`) shows that when a demand ab is positive, one of the paths ab, acb, adb, acdb, adcb can be removed while the cut and parity conditions persist. It does not follow the README's case analysis. No theorem is assumed.

This covers **only** that fact. The four-hub bound n/2+3, the 4n/9 headline, the probabilistic assignment argument, the lower bounds, the half-integral routing and planarity are **not** formalized, so the status is partial. The scope note says so plainly.

## Checks

- `scripts/verify_lean_target.py` on the top module passes: warnings-as-errors compile, audit of the declaration and kernel replay.
- The theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The five modules are registered in the usual places and `lean_delta.select` picks delta mode. The full project audit is left to CI.
- Status rows, CONTENTS, result pages and HISTORY are updated. Local repository validators and the math rendering check on the changed pages pass.
- An agent reviewed the definitions and statement adversarially against Section 3, including edge-use counting, the cut and parity hypotheses and non-vacuity on small instances. This is not independent human review.
- No existing Lean proof of this fact was found in upstream `lean/` or `integrations/`, and the README links no external Lean.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
