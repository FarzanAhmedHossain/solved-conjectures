## Summary

Formalizes the written results on [Pythagorean recurrence in multiplicative actions](https://github.com/1337isnot1337/solved-conjectures/tree/c99a4284129e20576687dd5ec02e36c7edc742a6/results/pythagorean-averages). The status is **partial** (🟡), because two published theorems are explicit hypotheses:

- Theorem 3.1 of Frantzikinakis, Klurman and Moreira (arXiv 2407.08360v3), on averages of multiplicative functions.
- Theorem 4.1 of Frantzikinakis and Mountakis (arXiv 2508.09778v3), on pretentious actions. Only the recurrence results use it.

**Proved from these hypotheses**

- For finitely generated actions, the triple averages for (mn, m² − n², m² + n²) vanish if the first or second function has zero projection to the pretentious factor. For (mn, m² − n², m² − 4n²) any of the three positions suffices.
- The norm versions, also for actions with infinitely many prime maps that satisfy the approximation condition.
- Norm convergence for finitely generated actions.
- For a set of positive measure, the average measure of the Pythagorean intersections has a strictly positive limit under finite generation, and a strictly positive upper limit under the approximation condition.

**Proved without them**

- The bound for the joint law of prime counts, and the decay along moving boxes.
- The facts about the approximation condition, with the log log example and the Bernoulli shift, whose prime images are not precompact.

**Differences from the text**

- The finitely generated case is derived from the more general one.
- For convergence, the nonvanishing of the zeta function on the line of real part one replaces a count of primes in intervals.

**Not covered**

- The two cited theorems, and the open question for arbitrary finite colourings.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/c99a4284129e20576687dd5ec02e36c7edc742a6/results/pythagorean-averages/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PythagoreanAverages` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
