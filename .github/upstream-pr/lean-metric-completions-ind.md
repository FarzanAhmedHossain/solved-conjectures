## Summary

Proves in Lean the written result on [metric completions and dimension](https://github.com/1337isnot1337/solved-conjectures/tree/13830a8dfdfb652288f4e2fb07bcb21847044a7a/results/metric-completions-ind). It answers Question 2 of Kulesza's problems in *Open Problems in Topology II*: is there a metric space, without extra set-theoretic assumptions, that has no completion preserving its small inductive dimension ind? Yes.

- For every n there is a metrizable space with ind = 0 and covering dimension n such that every completion contains a copy of the cube [0,1]ⁿ.
- One metrizable space with ind = 0 has only completions of infinite ind. Each of them contains every finite-dimensional separable metrizable space.
- The same holds for all completely metrizable spaces that contain these spaces, dense or not.
- The six lemmas of the written proof are proved.

The status is **complete** (✅). No published theorem is assumed. The theorems of Lavrentieff, Poincaré–Miranda and Menger–Nöbeling and the dimension of the cube are proved.

As the written proof explains, the construction is a variant of one by Wiman and Codex in Topology by Example. The Lean proof reuses parts of `WeakSelectionsMetrizable`. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/13830a8dfdfb652288f4e2fb07bcb21847044a7a/results/metric-completions-ind/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.MetricCompletionsInd` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
