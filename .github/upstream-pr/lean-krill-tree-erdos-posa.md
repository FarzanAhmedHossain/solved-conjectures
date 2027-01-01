## Summary

Formalizes the written answers to [Krill's problems on trees](https://github.com/1337isnot1337/solved-conjectures/tree/b01ecab3110e0903986de1cad8c3ad7c97eef6d1/results/krill-tree-erdos-posa). The status is **complete** (✅): no published theorem is assumed.

**Proved**

- Theorem A: for every infinite cardinal κ, trees without the κ-Erdős–Pósa property, trees of size κ that are not proper subgraphs of themselves, and κ pairwise non-embeddable trees exist exactly when κ is below the first ω-Erdős cardinal (or there is none). This answers Problems 1.13, 1.16 and 1.17.
- Theorem B: for rayless trees, the threshold in Problem 1.16 is a smaller strongly inaccessible cardinal. This answers Problem 1.18.
- Theorems C and D: the κ-, μ- and finite Erdős–Pósa properties are not equivalent. This answers Problem 1.21.
- Shelah's theorem on rooted trees and the facts from Krill's paper that the written proof quotes.

**Differences from the text**

- The Lean proof uses shift-invariant sequences instead of Skolem hulls and elementary maps, so Lemmas 2.1 and 2.2 are not stated in that form.
- All graphs have their vertices in one arbitrary universe.

**Not covered**

- The remarks about provability in ZFC.
- Whether the finite property implies the ℵ₀ version, which the written proof leaves open.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/b01ecab3110e0903986de1cad8c3ad7c97eef6d1/results/krill-tree-erdos-posa/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.KrillTreeErdosPosa` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
