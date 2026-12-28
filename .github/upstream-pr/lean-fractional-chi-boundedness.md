## Summary

Proves in Lean the written results on [fractional chromatic number and χ-boundedness](https://github.com/1337isnot1337/solved-conjectures/tree/870311c624bde6640fbbd1803e7539609c562bac/results/fractional-chi-boundedness). Both questions of Nguyen have a negative answer.

- Theorem 1: for a prime p, an integer k ≥ p and ε > 0 there is a finite graph with ω = p, χ > k and χ_f ≤ p + ε. Each of its induced subgraphs with clique number m < p has chromatic number at most C(m+2, 3).
- There is a χ-bounded hereditary class with χ_f ≤ ω³ that is not polynomially χ-bounded.
- There is a hereditary class with ω ≤ 3 and χ_f ≤ 4 whose triangle-free members are 4-colorable and whose chromatic number is unbounded. This answers the plain and the polynomial form of the second question.
- The remark on prescribed χ-bounding functions is included.

The status is **complete** (✅). No published theorem is assumed. The Lean proof uses other graphs than the written proof. They are shift graphs with levels. Ramsey's theorem replaces Dold's theorem, and a random order replaces the random projection. So the digraph on the sphere and Lemmas 2 to 6 of the written proof are not formalized, and the theorems do not depend on them. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/870311c624bde6640fbbd1803e7539609c562bac/results/fractional-chi-boundedness/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.FractionalChiBoundedness` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
