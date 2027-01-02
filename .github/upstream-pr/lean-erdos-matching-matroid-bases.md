## Summary

Formalizes the four written proofs on [the Erdős Matching Conjecture for matroid bases and covers](https://github.com/1337isnot1337/solved-conjectures/tree/5daeacafebe608a062a654a509a7c69d7ffe603a/results/erdos-matching-matroid-bases). The status is **complete** (✅) for the theorems and examples of that page, which is a partial result on the conjecture. No published theorem is assumed.

**Proved**, where the bound is max(C(pr−1, r), C(n, r) − C(n−p+1, r))

- `ordinary_matroid_max` and `rainbow_matroid_max`: for n ≥ pr − 1 the bound is the maximum number of bases of a rank-r matroid without p disjoint bases. It is also the largest possible minimum number of bases among p such matroids with no disjoint choice. `ordinary_extremal` describes the extremal families for p ≥ 3.
- `cover_bound` and `matroid_union_bound`: the bound holds for families covered by threshold conditions of total cost below p, and for unions of basis families whose matching numbers add up to less than p.
- `chain_bound` and `two_core_bound`: for n ≥ pr the bound holds for unions of tests without p disjoint members if the cores form a chain or there are only two of them. `schubert_nonbases_bound` is the case of nonbases of Schubert matroids.
- The examples on five-element blocks, nine vertices and six vertices that show the limits of the hypotheses.

**Also proved, because the theorems need it**

- `exists_disjoint_bases_or_deficient`: the packing form of Edmonds' matroid union theorem for finite matroids.

**Not covered**

- The Erdős Matching Conjecture for arbitrary uniform families. The result page links an external Lean proof of that case.
- The results of other authors quoted on the page, and the Python checks.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/5daeacafebe608a062a654a509a7c69d7ffe603a/results/erdos-matching-matroid-bases/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.MatroidBasisMatching` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
