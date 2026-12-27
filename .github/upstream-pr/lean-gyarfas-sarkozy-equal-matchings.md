## Summary

Proves in Lean the [written result](https://github.com/1337isnot1337/solved-conjectures/blob/6a3c48666a1e36cfb5d1df0ecdf771e1986fa315/results/gyarfas-sarkozy-equal-matchings/README.md) on [Gyárfás–Sárközy's equal matchings under condition A](https://github.com/1337isnot1337/solved-conjectures/tree/6a3c48666a1e36cfb5d1df0ecdf771e1986fa315/results/gyarfas-sarkozy-equal-matchings): the exact largest matching fraction for every number of colors, attained without four-cycles, under conditions A and C. The largest fraction that allows arbitrarily many colors is 2/3.

The goal of the [mission](https://github.com/1337isnot1337/solved-conjectures/blob/6a3c48666a1e36cfb5d1df0ecdf771e1986fa315/integrations/prove2me/missions/star-edge-matching-threshold) follows directly. That was checked in a scratch file that is not committed, and the mission files are not changed.

The status is **complete** (✅). Results that the page cites from other papers, its remark about another coloring and the literature search are not formalized. The written page's caveat about how to read the source question still applies. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/6a3c48666a1e36cfb5d1df0ecdf771e1986fa315/results/gyarfas-sarkozy-equal-matchings/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.GyarfasSarkozyEqualMatchings` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.GyarfasSarkozyEqualMatchings` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written page. This is not independent human review.

The Lean gate ran one upstream commit earlier. `main` was then merged in; it added a separate module, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/` and public Lean code (a bounded search). The only Lean found was the mission goal files with a proof placeholder.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
