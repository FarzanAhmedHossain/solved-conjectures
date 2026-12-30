## Summary

Adds a small part of the [Johansen–Helleseth–Kholosha exponential-sum results](https://github.com/1337isnot1337/solved-conjectures/tree/4c3272c44381c8c295a1b5c4be0751af2ab59861/results/johansen-helleseth-kholosha). The status is **partial** (🟡). Neither identity is verified in general.

**Proved with no assumption**

- The Gold sum identity when n / gcd(n, k) is 1, 2, 3, 4 or 6.
- The companion identity for k = 1.

**Conditional**

- The Gold sum identity in all degrees from `GeneratorIndependence`, and the companion identity from `CompanionIndependence`. Both hypotheses are the main steps of the repository's written proofs, not published theorems.

**Not covered**

- Those two main steps, the frequency calculation and the factorization results.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/4c3272c44381c8c295a1b5c4be0751af2ab59861/results/johansen-helleseth-kholosha/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.JohansenHellesethKholosha` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
