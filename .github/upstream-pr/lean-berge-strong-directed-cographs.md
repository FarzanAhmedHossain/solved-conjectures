## Summary

Formalizes the written proof of [Berge's strong path-partition statement for directed cographs](https://github.com/1337isnot1337/solved-conjectures/tree/11f927efdac4f0e36d2ac39cb16dfc59d502dc4b/results/berge-strong-directed-cographs). The status is **complete** (✅) for that theorem, which is a special case of Berge's open conjecture. No published theorem is assumed.

**Proved**, for every directed cograph G on a finite vertex set and every k

- `berge_strong_directed_cograph`: for each specified path partition of minimum cost Σ min(k, |p|) there is a partial proper k-coloring such that every path p meets exactly min(k, |p|) color classes.
- Section 1: the vertex set of any maximum family of r disjoint paths contains a maximum family of s paths for every s ≤ r.
- Section 2: the cost identity for ordered joins, and the statement for disjoint unions and ordered joins.
- Section 3: the statement for bidirected joins.
- For every finite loopless digraph: the case in which all paths of the partition have at most k vertices.

**Differences from the written proof**

- The theorem of Aharoni and Hartman on partitions with only long paths is not needed. The argument of Section 3 covers that case for directed cographs.
- Only concavity of the packing numbers is used, not universal length profiles.

**Not covered**

- Berge's conjecture for other digraphs, which remains open.
- One common coloring for all optimal partitions, which the written result does not claim.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/11f927efdac4f0e36d2ac39cb16dfc59d502dc4b/results/berge-strong-directed-cographs/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BergeStrongDirectedCographs` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
