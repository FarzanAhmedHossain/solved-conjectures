## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/fbb2aec13b493735d989077462cdd8931a01e142/results/erdos-hanani-signed-cesaro/PROOF.md) on [Erdős–Hanani's signed Cesàro sum problem](https://github.com/1337isnot1337/solved-conjectures/tree/fbb2aec13b493735d989077462cdd8931a01e142/results/erdos-hanani-signed-cesaro):

- positive integers aₙ = o(n) whose attainable signed Cesàro sums are exactly the even integers;
- both alternatives of the question fail at the interior exponents;
- the 1961 signing conjecture is false;
- the separate construction with power savings.

The goals of the [mission](https://github.com/1337isnot1337/solved-conjectures/blob/fbb2aec13b493735d989077462cdd8931a01e142/integrations/prove2me/missions/erdos-hanani-problem-four) follow. That was checked in a scratch file that is not committed, and the mission files are not changed.

The status is **complete** (✅). The earlier published positive case at exponent one and the unrestricted examples from earlier work are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/fbb2aec13b493735d989077462cdd8931a01e142/results/erdos-hanani-signed-cesaro/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.ErdosHananiSignedCesaro` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosHananiSignedCesaro` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. It did not check the 1961 original. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/` and public Lean code (a bounded search). The only Lean found was mission goal files with proof placeholders.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
