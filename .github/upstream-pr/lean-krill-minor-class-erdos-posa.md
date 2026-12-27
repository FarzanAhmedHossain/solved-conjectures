## Summary

Proves in Lean the written results on [Krill's problem on minors and the κ-Erdős–Pósa property](https://github.com/1337isnot1337/solved-conjectures/tree/097e95436f3364996824558045f89ffb5c4eb59e/results/krill-minor-class-erdos-posa):

- for every infinite cardinal κ there are graphs G, with κ⁺⁺ vertices, and Γ such that Γ still contains G after the deletion of any set of fewer than κ vertices, but no two disjoint subgraphs of Γ both have G as a minor;
- so neither the graphs with a G minor nor the graphs with a topological G minor have the κ-Erdős–Pósa property, and neither class has the finite Erdős–Pósa property (Problem 1.20);
- both classes have the property for every uncountable κ > |G|, so the graph must depend on κ.

The status is **complete** (✅). The written proof cites a theorem of Komjáth for a large family of graphs of which none is a minor of another. The part that is needed is proved here, following an argument of Pitz with stationary sets, and is not assumed. Komjáth's theorem in full and the remarks on trees and on the ray are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/097e95436f3364996824558045f89ffb5c4eb59e/results/krill-minor-class-erdos-posa/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.KrillMinorClass` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
