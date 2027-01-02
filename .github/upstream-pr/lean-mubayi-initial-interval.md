## Summary

Formalizes the written proof on [Mubayi's non-jump interval question](https://github.com/1337isnot1337/solved-conjectures/tree/52195bddd6ca676e482af3558395028c6d839a39/results/mubayi-initial-interval). The status is **complete** (✅) for the theorem of that page, which is a partial answer to the open question. No published theorem is assumed.

**Proved**, with α = r!/r^r

- `initial_interval`: there is η > 0 such that for every r ≥ 5, every point of [α, (1 + η)α] is the Turán density of a family of r-graphs and is not a jump for r.
- `alpha_isLeast`: α is the least positive Turán density, for every r ≥ 1.
- `five_dense`: the normalized Lagrangians of finite simple 5-graphs are dense in an interval starting at the value of one edge.

**Differences from the written proof**

- Finite words replace infinite ones, so all graphs are finite.
- The estimates hold for every weighting at or above the test value. No maximizer is needed.
- The density conclusion uses a direct family of r-graphs in place of the general closure theorem of Liu and Pikhurko.

**Not covered**

- Densities beyond the initial interval, where Mubayi's question stays open.
- A numerical value of η.
- The results of Li and Liu for large uniformities.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/52195bddd6ca676e482af3558395028c6d839a39/results/mubayi-initial-interval/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.MubayiInitialInterval` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
