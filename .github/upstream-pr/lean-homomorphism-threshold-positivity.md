## Summary

Proves in Lean the written results on [positive homomorphism thresholds](https://github.com/1337isnot1337/solved-conjectures/tree/6fdf11a9d509883ecffdc6b5573cf714a024edbb/results/homomorphism-threshold-positivity). They answer Problem 8.1 of Gishboliner, Huang and Liu.

The homomorphism threshold of a graph H is the infimum of all α for which one finite H-free graph receives a homomorphism from every finite H-free graph G of minimum degree at least α|G|.

- It is positive for every finite graph H of chromatic number at least 3.
- Let H have odd girth g and let ℓ be odd. The threshold for graphs without the odd cycles C₃, …, C_ℓ and with H-free targets is positive exactly when ℓ ≤ g + 2.
- The first statement remains true if only graphs of VC-dimension at most 4 are considered.
- Lemma 4, Proposition 5 and the statement for families of graphs are included.

The status is **complete** (✅). No published theorem is assumed. The theorem of Gishboliner, Hurley and Wigderson that the written proof cites for ℓ ≥ g + 4 is proved here. Some constructions differ from the written proof. Window graphs replace the random hypergraph, shift graphs replace Kneser graphs, and an explicit graph over a finite field replaces the sparse random graph. The definitions of the thresholds come from the existing module GemHomThreshold. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/6fdf11a9d509883ecffdc6b5573cf714a024edbb/results/homomorphism-threshold-positivity/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.HomomorphismThresholdPositivity` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
