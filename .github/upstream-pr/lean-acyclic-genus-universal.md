## Summary

Proves in Lean the written result on [acyclic colouring and universal graphs](https://github.com/1337isnot1337/solved-conjectures/tree/58fc06e6c27b3912a11884b17d58e16f03ec80aa/results/acyclic-genus-universal). It answers a question of Huynh, Mohar, Šámal, Thomassen and Wood: is there a graph that contains every graph of Euler genus g and has acyclic chromatic number o(g)? Yes.

Let a(g) be the largest acyclic chromatic number of a finite graph of Euler genus at most g.

- For every g, one countable graph contains every finite or countable graph of Euler genus at most g as an induced subgraph and has acyclic chromatic number at most a(g) + 21.
- No graph that contains them all can have acyclic chromatic number below a(g).
- a(g) ≤ 2112 g^(4/7) for g ≥ 1. This is the bound of Alon, Mohar and Sanders, proved here with an explicit constant. So the universal graph needs only O(g^(4/7)) colours.
- For planar graphs 21 colours suffice.
- The four lemmas of the written proof are proved.

The status is **complete** (✅). No published theorem is assumed. The proof replaces the product structure theorem and Miller's additivity theorem by direct arguments.

For infinite graphs, Euler genus at most g is defined by requiring it of every finite subgraph. The step from a graph embedded in a surface to this condition is explained on the page and is not part of the Lean proof. The lower bound for a(g), which the written proof only quotes, is not covered. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/58fc06e6c27b3912a11884b17d58e16f03ec80aa/results/acyclic-genus-universal/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.AcyclicGenusUniversal` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
