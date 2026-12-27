## Summary

Proves in Lean the written results on [Hindman–Leader–Strauss: finite sums and image maximality](https://github.com/1337isnot1337/solved-conjectures/tree/895a5a56fe3fb32d03c4d2ac6fd7d68b3fe664ca/results/hindman-leader-strauss-consecutive-triples):

- the sliding theorem: finite sums together with all shifts of rows with end coefficients one lie in any central set, which answers Question 3.5 positively;
- Question 5.10 has a negative answer;
- Conjecture 5.2 is false: rows can be adjoined to the Deuber–Hindman matrix on its own columns;
- the published theorem that the written text cites, that an image partition regular finite matrix has an image in every central set, is proved and not assumed.

The status is **complete** (✅) for the written results. The necessity results that the text quotes from the paper are not formalized; see [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/895a5a56fe3fb32d03c4d2ac6fd7d68b3fe664ca/results/hindman-leader-strauss-consecutive-triples/FORMALIZATION.md), which also describes the argument used for the cited theorem.

## Checks

- `lake build Conjectures.HLSConsecutiveTriples` and a strict compile under `-M4500` succeed, with narrow imports.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.HLSConsecutiveTriples` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the audit page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages and the journal paper. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no existing proof.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
