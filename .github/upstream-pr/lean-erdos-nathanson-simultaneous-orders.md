## Summary

Formalizes the written proof on [minimal bases at consecutive orders](https://github.com/1337isnot1337/solved-conjectures/tree/3947e51fc5e269ef23a7db56f5baa57a563f5518/results/erdos-nathanson-simultaneous-orders). The status is **partial** (🟡): the case h = 4 assumes one published lemma.

**Proved with no assumption**

- The theorem for every h ≥ 5.
- The stage, thinning and reservoir lemmas, and most of the steps of Pilatte's construction that are used.

**Assumed, as an explicit hypothesis**

- Lemma 5.2 of Pilatte, on the equidistribution of products of three irreducible polynomials. It is needed for h = 4 only.

**Not covered**

- The quantities N(h), I(h) and S(h) are not defined in Lean.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/3947e51fc5e269ef23a7db56f5baa57a563f5518/results/erdos-nathanson-simultaneous-orders/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosNathansonSimultaneousOrders` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
