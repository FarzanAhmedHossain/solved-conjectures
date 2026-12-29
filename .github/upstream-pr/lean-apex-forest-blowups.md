## Summary

Formalizes the written result on [blowups of apex-forests](https://github.com/1337isnot1337/solved-conjectures/tree/301b599c9a843026cc822ada088deb7f3959b206/results/apex-forest-blowups), which solves a problem of Distel and coauthors on proper minor-closed classes of graphs.

- **Theorem 1.** For every proper minor-closed class there is a constant c such that every graph with n vertices in the class is contained in the strong product of an apex-forest and a complete graph with at most c√n vertices.
- **Theorem 2.** After deleting at most c√n vertices, the rest has a tree-partition with parts of at most c√n vertices.
- **Corollary.** Two is always enough for the treewidth of the host, and it is needed exactly when the class has unbounded treewidth. For graphs without a K_t minor with t ≥ 5 the answer is exactly two.
- **Forests do not suffice.** Some planar-type graphs with n vertices, without a K_5 or K_(3,3) minor, need parts of order n^(2/3) when the host is a forest.

The status is **complete** (✅). No published theorem is assumed. The excluded grid theorem (without an explicit bound), Menger's theorem and a weak form of Mader's bound on the number of edges are proved. The rounds of cuts come from the existing module `BallTouchingBlowups`.

Remark 1, that the trees can have height O(log log n), is not covered. Neither is the separate argument for planar graphs by circle packings, because the general case includes it. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/301b599c9a843026cc822ada088deb7f3959b206/results/apex-forest-blowups/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ApexForestBlowups` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
