## Summary

Formalizes [Chen's prescribed-parity exact-one-marker conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/a29f16b1a2dbc1bc3b4aa6364882ef65dcc1966a/results/chen-prescribed-parity-exact-one-marker), the second question of Chen's Problem 6.5. The status is **complete** (✅): no published theorem is assumed.

**Proved**

- `parity_packing_or_cover`: for every t there is a bound such that every finite graph with disjoint demand pairs and prescribed parities has either simple paths of the right parity for t different demands, at most two through each vertex, or a vertex set of bounded size that meets all such paths.
- The same for cycles through exactly one marker edge, for paths of any parity, and for signed edges with shared terminals.
- Congestion two is necessary: with at most one path through each vertex the statement fails, even if all demands ask for even paths.
- The bound is at least of order t log t.
- The goal statement in `integrations/prove2me/missions/chen-prescribed-parity-exact-one-marker`.

**The proof differs from the written one.** It does not use the theorems of Huynh, Joos and Wollan, of Marx and Wollan, or of Marx, Seymour and Wollan. It works with havens, a maximum cut of a mesh and a theorem of Gallai type proved from Tutte's theorem.

**Credit.** The modules `Conn`, `Haven`, `Minor` and `Free` are ported from Jaaaayden's Lean proof of the parity-free theorem in `integrations/mission-proofs/live`, and parts of `Parity` are adapted from it. They keep the copyright notice, and the Apache 2.0 license is included.

**Not covered**

- The routing and free-terminal lemmas of the written proof as separate statements. The Lean argument does not need them.
- An explicit formula for the bound, and the script `verify_annulus.py`.
- Chen's Problem 6.6, which remains open.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/a29f16b1a2dbc1bc3b4aa6364882ef65dcc1966a/results/chen-prescribed-parity-exact-one-marker/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ChenPrescribedParityMarker` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
