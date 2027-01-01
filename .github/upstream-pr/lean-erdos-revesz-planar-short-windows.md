## Summary

Formalizes the written proof on [new sites in short windows of a planar random walk](https://github.com/1337isnot1337/solved-conjectures/tree/baf7a4420b8d80f906de0e36445458d3f246c544/results/erdos-revesz-planar-short-windows), a case of Question 19(i) of Erdős and Révész (1987). The status is **partial** (🟡): one published theorem is an explicit hypothesis, Theorem 1.4 of Dembo, Peres, Rosen and Zeitouni (Annals of Mathematics, 2004) on the cover time of a disk.

**Proved without that hypothesis**

- Theorem 3: above the transition, the joint limit of the local time and the normalized logarithm of R/F, with the Laplace law as second marginal.
- Above the transition, a discovery occurs with probability tending to one, and log(R/F) has the stated leading term.
- The exponential limit of the local time, the range law with its moments, and an expansion of the planar potential kernel with error of order 1/|x|.

**Proved from that hypothesis**

- Theorem 1: the law of log(1+F)/log m, the events of no discovery below and at the transition, and the limit of the whole curve on compact intervals.
- Theorem 2: the relative tail estimate for F/R, uniform in t ≥ t₀, the probability of a discovery, the uniform limit law given a discovery, and the asymptotics of all positive moments.
- The probabilities e⁻¹ and 1 − e^(−1/2) stated in the result's README.

The versions with the other endpoint conventions are included.

**Not covered**

- The cover-time theorem itself.
- The comparison with earlier work and the additional remarks in the review.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/baf7a4420b8d80f906de0e36445458d3f246c544/results/erdos-revesz-planar-short-windows/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PlanarShortWindows` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
