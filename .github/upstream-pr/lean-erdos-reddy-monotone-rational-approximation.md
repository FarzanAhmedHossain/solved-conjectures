## Summary

Formalizes the written proof on [rational approximation of reciprocals of monotone entire functions](https://github.com/1337isnot1337/solved-conjectures/tree/3e9374b3c7ae5b05aab37a9f1e7bad38fcbc32cf/results/erdos-reddy-monotone-rational-approximation). The status is **complete** (✅): no published theorem is assumed.

**Proved**

- For every type τ > 0 and every positive sequence tending to zero, a real entire function of order 1/2 and type τ increases strictly from 1 to 2 on the ray, and the best rational approximation error of its reciprocal is eventually at least that sequence.
- The negation of Problem 9 as printed.
- An entire function bounded on the ray with log⁺ M(r) = o(√r) is constant.
- Theorem 2: the upper bounds under power decay and a derivative sign, and functions that attain them at every large degree.
- Lemma 3, the Newman–Gonchar logarithmic integral estimate and the other estimates that are used.

**Differences from the text**

- The asymptotic of the Mittag-Leffler function comes from Fourier inversion, with error o(1) in place of O(1/x). The later argument needs only this.
- The examples show that the limit in (23) exists and is positive. They do not record its value.

**Not covered**

- The alternative derivation from Popov's theorem, and the earlier constructions cited for context.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/3e9374b3c7ae5b05aab37a9f1e7bad38fcbc32cf/results/erdos-reddy-monotone-rational-approximation/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosReddyRational` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
