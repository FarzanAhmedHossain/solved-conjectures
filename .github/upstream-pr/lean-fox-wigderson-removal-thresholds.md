## Summary

Formalizes the two written proofs on [the order and the values of removal thresholds](https://github.com/1337isnot1337/solved-conjectures/tree/71ab118a415ba8ab5a49026712e4e5def724c9c6/results/fox-wigderson-removal-thresholds), which answer questions of Fox and Wigderson. The status is **complete** (✅): every numbered statement is proved and no published theorem is assumed.

**Proved**

- **Order.** The chromatic threshold of every finite graph is at most its linear removal threshold. Hence one of the six strict orders of the four thresholds is impossible, and examples show that the other five occur.
- **Values.** For every r ≥ 4 the linear removal threshold takes infinitely many values on graphs of chromatic number r, and these accumulate at (2r−5)/(2r−3).
- **Subgraphs.** The linear removal threshold can increase when passing to an induced subgraph of the same chromatic number.
- The theorem of Goddard and Lyle on dense graphs without a clique, the theorem of Łuczak on dense triangle-free graphs, and the lemma of Fox and Wigderson on edges in many cliques.

**Not covered**

- The full formula for the chromatic threshold and other parts of cited theorems that the proofs do not need. The page lists them, and two small differences in the example graphs.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/71ab118a415ba8ab5a49026712e4e5def724c9c6/results/fox-wigderson-removal-thresholds/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.FoxWigdersonRemovalThresholds` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
