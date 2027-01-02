## Summary

Partial formalization (🟡) of [the chromatic Turán problem for edges and spectral radius](https://github.com/1337isnot1337/solved-conjectures/tree/04bfdf39290fc2abf4b109ef793ac9a786d9e6ad/results/chromatic-turan-second-layer). No published theorem is assumed. The status is partial because the written structure theorem also gives an algorithm, and Lean proves only that its output exists.

**Proved**, for graphs on n vertices without a clique of order r + 1 that need at least r + k colors, where 3r ≥ 4k and n is large

- `spectral_theorem`: for k ≥ 2 the graph with the largest spectral radius is unique up to isomorphism, and it is the explicit graph `Extremal r k n`. It also has the largest number of edges.
- `edge_theorem`: for k ≥ 1 the exact edge maximum.
- `simultaneous_maxima`: both statements in elementary terms.

**Proved for general parameters**

- `minL_eq_iff` and `minW_eq_iff`: the lower bounds for the leading costs are sharp exactly when k ≤ r − 1.
- `forest_realized`: every forest of missing pairs is realized.
- `spec_structure` and `edge_structure`: the structure of the maximizers and the first terms of both maxima.
- `spectral_list`: above a threshold the spectral maximizers are exactly the graphs from a finite list for each residue of n modulo r.
- `cost_test`, `isCostL_iff` and `isCostW_iff`: the finite test for the costs.

**Differences from the written proofs**

- The existence of the lists is proved with the implicit function theorem in place of quantifier elimination.
- A product with a triangle-free graph of large chromatic number replaces the random construction.

**Not covered**

- The algorithm that computes the threshold, the lists and the constant term.
- The assertion that all choices within one step of the enlargement order give isomorphic graphs. Lean fixes one choice and proves that it is the unique maximizer.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/04bfdf39290fc2abf4b109ef793ac9a786d9e6ad/results/chromatic-turan-second-layer/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ChromaticTuranSecondLayer` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
