## Summary

Proves in Lean the written result on [the first missing prime power in a random conjugacy class](https://github.com/1337isnot1337/solved-conjectures/tree/778c0b604b7879fbd56d1bd2f05b04f8eb8b7df3/results/erdos-turan-conjugacy-class-orders). It answers a question in Erdős and Turán, *On some problems of a statistical group theory, VI* (1970).

- **The limit.** For a uniform conjugacy class of Sₙ, the probability that the order is divisible by every prime power up to the cutoff Bₙ(x) tends to exp(−8√π·e^(−x/2)), for every real x. The error is O((log log n)²/log n).
- **Theorem A.** The order is within O(log log n/log n) in total variation of a random integer with independent prime exponents.
- **Theorem B.** The missing small prime powers and the dividing large ones are counted by asymptotically independent Poisson variables, with a rate, also for finitely many bands and for primes only.
- **The prime number theorem** in the form π(u) = ∫₂ᵘ ds/log s + O(u/(log u)³), which the written proof cites, is proved from Mathlib.

The status is **complete** (✅). No published theorem is assumed. A few intermediate estimates differ from the written proof, for example a slightly weaker error in (7). The final rates are the same. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/778c0b604b7879fbd56d1bd2f05b04f8eb8b7df3/results/erdos-turan-conjugacy-class-orders/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosTuranConjugacyClassOrders` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
