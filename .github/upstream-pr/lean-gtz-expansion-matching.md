## Summary

Formalizes the written proof of [Conjecture 4.4 of Gerbner, Tompkins and Zhou](https://github.com/1337isnot1337/solved-conjectures/tree/66bbac8c33eab7d74bb1df730d362b2485877873/results/gtz-expansion-matching). The status is **complete** (✅): no published theorem is assumed.

**Proved**

- Theorem 1: upper and lower bounds for the Turán number of the expansion of G together with s+1 disjoint edges, for large fixed s.
- Corollary 2, which is Conjecture 4.4, for every uniformity r ≥ 3.
- The lemmas of the written proof, and the examples of Section 8.
- The cited results: the Erdős box theorem, Kővári–Sós–Turán, clique removal, stability and the Fisher–Ryan and Maclaurin inequalities.

**Differences from the text**

- One constant in Lemma 6 is weaker, which does not affect the theorem. FORMALIZATION.md records this.

**Not claimed**

- The unnumbered remarks listed in FORMALIZATION.md.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/66bbac8c33eab7d74bb1df730d362b2485877873/results/gtz-expansion-matching/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.GtzExpansionMatching` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
