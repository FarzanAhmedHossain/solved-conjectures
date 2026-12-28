## Summary

Proves in Lean most of the written results on [the disc algebra and homeomorphisms of the circle](https://github.com/1337isnot1337/solved-conjectures/tree/7cfe4557ac6380e4434345c685de435a1e23096c/results/disc-algebra-homeomorphisms), on Problem 8.12 of Hayman and Lingham.

Take the functions f∘φ on the circle, where f is in the disc algebra and φ is a sense-preserving homeomorphism of the circle. Shapiro conjectured that no such function agrees with a certain lacunary series L on a set of positive measure.

- The conjecture is false. Every continuous function on the circle agrees with a function of this kind outside a set of arbitrarily small measure, and the supremum norm does not increase.
- L is not itself such a function, and none agrees with it almost everywhere.
- A nonconstant function of this kind is not constant on any arc and has a continuous extension to the closed disc that is open, light and sense-preserving inside.
- The converse of the last point is proved from Stoïlow's factorisation theorem.

The status is **partial** (🟡). Stoïlow's theorem, in a form combined with uniformisation, is an explicit hypothesis of `theorem_two` and is not proved. The disproof of the conjecture does not use it. The theorem of Rudin and Carleson and Fatou's theorem on radial limits are proved here. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/7cfe4557ac6380e4434345c685de435a1e23096c/results/disc-algebra-homeomorphisms/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.DiscAlgebraHomeomorphisms` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
