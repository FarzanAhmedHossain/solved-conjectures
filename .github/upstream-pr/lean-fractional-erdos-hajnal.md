## Summary

Proves in Lean, in part, the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/2fe8641f65521ed0e49867b92963cadb6a377dc3/results/fractional-erdos-hajnal/PROOF.md) on the [fractional Erdős–Hajnal conjecture of Mohar and Wu](https://github.com/1337isnot1337/solved-conjectures/tree/2fe8641f65521ed0e49867b92963cadb6a377dc3/results/fractional-erdos-hajnal):

- graphs of arbitrarily large fractional chromatic number whose subgraphs without a complete bipartite graph K(s,t) are (s+8)-colourable, and the ten-colour case for the four-cycle;
- the failure of the conjecture for every girth at least five, and the case of girth three;
- if a fixed graph can always be avoided then it is not bipartite, and the converse under Steiner's theorem.

The status is **partial** (🟡): the converse direction takes the explicit hypothesis `SteinerOddGirth`, a consequence of Theorems 1.5 and 1.6 of arXiv:2608.02522v2, an unrefereed preprint, which is not proved in Lean. The girth-four case, the ordinary chromatic version and the remark on a question of Li are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/2fe8641f65521ed0e49867b92963cadb6a377dc3/results/fractional-erdos-hajnal/FORMALIZATION.md).

Mathlib has no fractional chromatic number, so the module defines it by weights on independent sets and checks it on complete graphs and proper colourings.

## Checks

- `lake build Conjectures.FractionalErdosHajnal` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.FractionalErdosHajnal` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages and the cited preprints. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search). No Lean proof of this result was found.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
