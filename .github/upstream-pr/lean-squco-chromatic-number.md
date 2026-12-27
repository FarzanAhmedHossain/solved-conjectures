## Summary

Proves in Lean the [written theorems](https://github.com/1337isnot1337/solved-conjectures/blob/6ed1878050e1c2aa82b60c3004d5685ac2a90abc/results/squco-chromatic-number/PROOF.md) on [square-complementary graphs](https://github.com/1337isnot1337/solved-conjectures/tree/6ed1878050e1c2aa82b60c3004d5685ac2a90abc/results/squco-chromatic-number) (Sivaraman's question, Problem 30 of the 2024 Barbados workshop):

- for every prime power q ≡ 3 mod 4 with q ≥ 43 there is a graph on q³ vertices whose square is isomorphic to its complement, with chromatic and clique number q;
- so the chromatic number of such graphs is unbounded;
- Lemmas 1 to 4 and the sixteen small cases.

The status is **complete** (✅) for the written theorems. The computational remarks outside them are not reproduced. The criterion of Lemma 1 is due to idyllic47, as the written proof says; their Lean code proves one graph and was not copied. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/6ed1878050e1c2aa82b60c3004d5685ac2a90abc/results/squco-chromatic-number/FORMALIZATION.md). No published theorem is assumed.

## Checks

- `lake build Conjectures.SqucoChromaticNumber` succeeds with narrow imports. The file `SqucoChromaticNumber/Tables.lean` holds the kernel checks (`decide +kernel`) for the sixteen small primes and takes a few minutes to compile.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.SqucoChromaticNumber` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages and the source problem. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search). The closest public work is idyllic47's repository, cited on the result page, which does not claim unboundedness.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
