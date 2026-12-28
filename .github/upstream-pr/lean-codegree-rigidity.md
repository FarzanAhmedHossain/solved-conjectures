## Summary

Proves in Lean the written results on [codegree and rigidity](https://github.com/1337isnot1337/solved-conjectures/tree/9619d877d6067b64ceb01b6d989af7cb35abf9e2/results/codegree-rigidity). They answer a question of Krivelevich, Lew and Michaeli.

Let every two different vertices of a finite graph G have at least k common neighbours.

- G is ⌊k/16⌋-rigid. So the constant asked for exists.
- If G has at least k³ vertices and k ≥ 1, then G is k-rigid. The dimension is best possible.
- If every two vertices have at least d + 1 common neighbours and G has at least (d+1)³ vertices, then G is globally d-rigid.
- The constant cannot be larger than 27/32. There are also graphs on at least 2.6d vertices with codegrees at least d that are not d-rigid, for all large d.

The status is **complete** (✅). No published theorem is assumed. The theorem of Villányi, the partition theorem of Krivelevich, Lew and Michaeli and Jordán's theorem on global rigidity, which the written proof cites, are proved here. A lemma on dense graphs replaces the minimum degree theorem of Jordán, Liu and Villányi. Explicit graphs over finite planes replace the random graphs in the last section.

Rigidity means infinitesimal rigidity of generic frameworks. The equivalence with the absence of continuous deformations (Asimow and Roth) is not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/9619d877d6067b64ceb01b6d989af7cb35abf9e2/results/codegree-rigidity/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.CodegreeRigidity` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
