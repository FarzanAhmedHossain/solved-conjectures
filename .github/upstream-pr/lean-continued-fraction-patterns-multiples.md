## Summary

Formalizes part of the written results on [recurrent continued fraction patterns in integer multiples](https://github.com/1337isnot1337/solved-conjectures/tree/1fa7e4b6f59cd1d51c46ad04abea62c05563b2f6/results/continued-fraction-patterns-multiples). The status is **partial** (🟡): two cited theorems are explicit hypotheses, and two of the four texts are not covered.

**Proved from Theorem 1.11 of Einsiedler, Fishman and Shapira** (`EFSTheorem111`)

- Let α be badly approximable, w a finite word of positive integers and M ≥ 1. Then some positive multiple n of M has w infinitely often in the continued fraction of nα. Such n can be arbitrarily large.

**Proved from Theorem 1.8 of Einsiedler and Lindenstrauss** (`ELTheorem18`)

- The uniform theorem: a bounded list of multipliers works at every large denominator scale, with bounds depending only on the approximation constant, M and w.
- Its corollary: one multiplier from the list gives w a positive upper frequency. The deduction from the uniform statement needs no hypothesis.

**Different from the text**

- The uniform theorem follows the route of the note on perfect powers with exponent one, so the adelic averaging result cited in the uniform note is not needed.

**Not covered**

- The theorem on perfect powers for exponents at least two.
- The example with lower frequency zero.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1fa7e4b6f59cd1d51c46ad04abea62c05563b2f6/results/continued-fraction-patterns-multiples/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ContinuedFractionPatternsMultiples` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
