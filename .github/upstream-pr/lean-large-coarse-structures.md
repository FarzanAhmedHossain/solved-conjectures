## Summary

Proves in Lean the written results on [large coarse structures](https://github.com/1337isnot1337/solved-conjectures/tree/f6975d6f95033531bbe47456fc669dcca736262a/results/large-coarse-structures). They answer Problem 6.16 of T. Banakh, *Small uncountable cardinals in large-scale topology*, in ZFC.

A coarse structure on the natural numbers is finitary if each of its relations has a uniform bound for the number of neighbours of a point. It is large if every infinite set A has a relation in the structure for which each point is a neighbour of a point of A. The problem asks whether there are infinitely many, or continuum many, pairwise non-asymorphic large coarse structures.

- There are 2^𝔠 pairwise non-asymorphic large finitary coarse structures. No larger number is possible.
- Any two large finitary structures have the same close pairs of sets. So this also gives a second negative answer to Problem 2.11 of Banakh and Protasov.
- There is a large finitary structure that is different from the structure of all finitary entourages.

The status is **complete** (✅). No published theorem and no extra set-theoretic hypothesis is assumed. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/f6975d6f95033531bbe47456fc669dcca736262a/results/large-coarse-structures/FORMALIZATION.md).

## Difference from the written proof

The Lean proof works with divisibility in a monoid of germs of increasing functions in place of almost inclusion of sets. The intermediate statements of Sections 2 to 5 therefore do not appear in their written form.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.LargeCoarseStructures` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
