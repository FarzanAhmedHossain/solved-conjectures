## Summary

Proves in Lean the written results on [graph eigenvalue multiplicity](https://github.com/1337isnot1337/solved-conjectures/tree/aadc7d0169ed533108ede77b7042ab6f087deba7/results/bukh-graph-multiplicity). This settles a conjecture of Boris Bukh.

Fix a totally real algebraic integer μ of degree d. Let E(n) be its largest multiplicity as an adjacency eigenvalue of a simple graph on n vertices.

- E(n)/n tends to 1/d. More precisely n/d − C·n/log n ≤ E(n) ≤ n/d.
- For every m some symmetric integer matrix of order 4dm has multiplicity at least 4m − 1 at μ. This is the largest value if μ is not representable, meaning that no symmetric integer matrix has only conjugates of μ as eigenvalues.
- For μ = 2cos(2π/21) and infinitely many other numbers, n/d − E(n) has order exactly n/log n. This also answers Bukh's question whether a gap of order √n can be unavoidable.
- If the conjugates of μ have positive sum or sum less than −d, the gap is at least of order √n, and exactly of this order if μ is representable.
- In degree two the gap is bounded if the conjugates have sum −2, −1 or 0, and of order √n otherwise.

The status is **complete** (✅). No published theorem is assumed. The facts that the text cites are proved in Lean, among them Yatsyna's statement on interlacing polynomials for 2cos(2π/Q).

Two intermediate steps differ from the text. A unimodular lattice replaces the rational model with integral local bases, and the bounded matrices have order 4dm instead of 4dm + 1. The classification of the second term in higher degrees stays open. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/aadc7d0169ed533108ede77b7042ab6f087deba7/results/bukh-graph-multiplicity/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BukhGraphMultiplicity` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
