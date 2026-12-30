## Summary

Formalizes the written proof on [paths of finite length to the boundary of a finely open set](https://github.com/1337isnot1337/solved-conjectures/tree/55f5c42318d0cc5ed445f37d2eb837f5b379c7a6/results/finely-open-finite-paths), Problem 7.50 of Hayman and Lingham. The status is **partial** (🟡): four published theorems are explicit hypotheses.

The Keldysh measure of V at x is the law of the point where Brownian motion from x first reaches the complement of V.

**Proved from the hypotheses**

- For every finely open set V in dimension n ≥ 2 and every x in V, almost every point for the Keldysh measure is the end of a path of finite length that starts at x and stays in V until its end.
- If V lies in a ball of radius R, there is a random path of this kind whose end has the Keldysh measure as its law and whose mean length is at most CR, where C depends only on n.

**Proved without the hypotheses**

- The main analytic step, which builds the random paths as limits of gradient lines.
- The measurability of hitting times of Borel sets.

**Hypotheses**

- `FundamentalConvergence`: the fundamental convergence theorem for superharmonic functions (Brelot, Cartan).
- `BaseTheorem`: the base of a set is a Borel set, and the points of the set outside its base form a polar set.
- `HuntSweeping`: Hunt's theorem that the law of the hitting position gives the swept Green function.
- `HuntHittingPoint`: at the hitting time of a Borel set, Brownian motion is almost surely in the set or in its base.

**Different from the text**

- The proof follows gradient lines of smoothed functions instead of Green lines of smooth domains, so Lemmas 1 to 4 of the note are not stated in their original form.
- The theorems hold for every process that is a Brownian motion from x. The existence of such a process is not proved here.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/55f5c42318d0cc5ed445f37d2eb837f5b379c7a6/results/finely-open-finite-paths/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.FinelyOpenFinitePaths` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
