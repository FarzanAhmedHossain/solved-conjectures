## Summary

Formalizes [the lower bound for Erdős problem 813](https://github.com/1337isnot1337/solved-conjectures/tree/d1589e33e38bb1ae54513c4865dda6b00760fac6/results/erdos-813-local-triangle). The status is **complete** (✅) for the theorems of that page, which are a partial result on the problem. No published theorem is assumed.

**Proved**

- `average_degree_le`: a nonempty finite graph G with no four-clique and no Moser spindle has average degree at most C·α(G)^(11/8), with an absolute constant C.
- `clique_lower_bound`: if every seven vertices of a graph on n vertices contain a triangle, the graph has a clique of order at least c·n^(8/19).
- `h_lower_bound`: the same bound for the minimum clique number h(n).
- The earlier exponents 18/13 and 13/31 of the two-threshold note, deduced from the stronger bound.

**Differences from the written proof**

- A greedy choice column by column replaces random sampling in the estimate for long rows.
- A selection that minimizes one quantity replaces the iteration.
- The class of isolated extenders is simpler, and the parameters are powers of one integer.

**Not covered**

- The separate estimates (4) to (7) and the iteration of the two-threshold note.
- The upper bound for h(n) and the earlier lower bounds, which are due to other authors.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/d1589e33e38bb1ae54513c4865dda6b00760fac6/results/erdos-813-local-triangle/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.Erdos813LocalTriangle` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
