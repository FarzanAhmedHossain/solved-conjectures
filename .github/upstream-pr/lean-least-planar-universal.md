## Summary

Formalizes the written proof on [a least graph containing every planar graph](https://github.com/1337isnot1337/solved-conjectures/tree/548e6f2a3fdac7ff7a1c5c556b16db64db17119d/results/least-planar-universal). The status is **complete** (✅): no published theorem is assumed.

**Proved**

- There are two countable graphs that both contain every finite or countably infinite planar graph, such that no graph containing every planar graph is a subgraph of both. So there is no least one, which answers the question of Huynh, Mohar, Šámal, Thomassen and Wood.
- For any countable graph V in which every three vertices have finitely many common neighbours, there is such a partner for V.
- A graph that contains every planar graph still does so without any one vertex or edge.
- Lemmas 1 to 8 of the note, with the one exception below.

**The definition of planarity**

- A graph is planar here if each of its finite induced subgraphs has a straight-line drawing without crossings. By Fáry's theorem and compactness this is the usual notion. That equivalence is not formalized, but the result does not depend on the choice: the two graphs contain every countable graph without K₅ and K₃,₃ minors, and the planar graphs used against a common subgraph have straight-line drawings as whole infinite graphs.

**Different from the text**

- Lemmas 4 and 5 use K₃,₃ minors and edge counts instead of faces, and the final measure argument is replaced by the construction of one word.
- The clause on faces in Lemma 3(1) is proved for rotation systems of genus zero, not for topological drawings. The theorem does not use it.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/548e6f2a3fdac7ff7a1c5c556b16db64db17119d/results/least-planar-universal/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.LeastPlanarUniversal` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
