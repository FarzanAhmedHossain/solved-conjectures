## Summary

Formalizes the written theorem on [Fuglede's conjecture in cyclic groups above density one thirtieth](https://github.com/1337isnot1337/solved-conjectures/tree/c0eb34f58c5de0ba3f225ba28ca83c2cd91eb49d/results/fuglede-cyclic-density). All of the written theorem is proved (✅), and no published theorem is assumed. The theorem is itself a partial result: index 30 and the problem on the real line stay open.

**Proved**

- Fix a set of m frequencies in the cyclic group of order N that is a spectrum of at least one set. If N < 30m, one set of shifts tiles the group with every such set. In particular m divides N.
- The same conclusion for N/m = 3·2ᵃ and N/m = 4·3ᵃ.
- So every spectral set of size m tiles in these ranges.
- The reduction at odd primes that the text cites from Uyar (Proposition 7 under condition (5)), in its existence form.

**Differences from the text**

- Divisibility by p among algebraic integers replaces the Fourier transform in characteristic p.

**Not covered**

- Index 30, the real line, and whether the bound 30 is best possible.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/c0eb34f58c5de0ba3f225ba28ca83c2cd91eb49d/results/fuglede-cyclic-density/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.FugledeCyclicDensity` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
