## Summary

Proves in Lean the written result on [minor-closed classes in blowups of graphs of bounded pathwidth](https://github.com/1337isnot1337/solved-conjectures/tree/abd330be40924c45ddd9b2c840158d8d655ba3ed/results/pathwidth-four-blowups). It answers a question of Distel, Dujmović, Eppstein, Hickingbotham, Joret, Micek, Morin, Seweryn and Wood.

- **Theorem.** For every proper minor-closed class there is a constant c such that every n-vertex graph in the class is contained in H ⊠ K_m, where H has pathwidth at most four and m ≤ c√n.
- Lemmas 1, 2 and 3 and Remark 3 of the written proof are proved.
- The published inputs of Lemma 2 (spreading weights, padded partitions and a weighted separator theorem for graphs without a K_h minor) are proved in the form that is needed.

The status is **complete** (✅). No published theorem is assumed.

**One difference from the written proof.** Its last step applies a published theorem on blowups of fans. The Lean proof replaces that step by a sweep with better exponents followed by two rounds of ordinary separators, so the theorem on fans is not needed. The statement is unchanged. Remarks 1 and 2 and the separate circle-packing proof for planar graphs are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/abd330be40924c45ddd9b2c840158d8d655ba3ed/results/pathwidth-four-blowups/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PathwidthFourBlowups` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
