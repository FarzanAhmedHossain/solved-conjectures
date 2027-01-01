## Summary

Formalizes the written proof on [ranked excursions of a simple random walk](https://github.com/1337isnot1337/solved-conjectures/tree/e853cdc6bf2dad97510b025b4c54e6d29462b663/results/csaki-erdos-revesz-excursion-coverage), which answers Questions 1 and 2 of Csáki, Erdős and Révész (1985). The status is **complete** (✅): no published theorem is assumed.

**Proved**

- For every deterministic count f and every 0 < x < 1, the f(n) longest excursions cover at least (1 − x)n steps for all large n, almost surely, if and only if f is eventually positive and an explicit series converges. If the test fails, strict failures occur infinitely often.
- The simpler form of the test for nondecreasing counts.
- The threshold for the third-logarithm correction: coverage for b > 3/2 and failure for b ≤ 3/2, including equality.
- Question 2: the covered fraction tends to one almost surely if and only if the sum of exp(−c·bⱼ) over the block minima bⱼ converges for every c > 0.

**Differences from the text**

- The Lean proof works with the walk directly and uses no Brownian motion. The Pitman–Yor representation, the Berry–Esseen theorem and the embedding estimate are replaced, not formalized.
- The derivative formula (6) for the rate is not stated. Two-sided bounds on its increments take its place.
- A restart argument takes the place of the Hewitt–Savage zero-one law.

**Not covered**

- The comparisons with earlier literature and the example in the review of a sparse sequence.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e853cdc6bf2dad97510b025b4c54e6d29462b663/results/csaki-erdos-revesz-excursion-coverage/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ExcursionCoverage` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
