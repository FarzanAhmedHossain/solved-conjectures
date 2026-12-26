## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/50de85f5fa53e4e0463b4915b4af4b8de460fbd0/results/pach-raz-solymosi-rigidity/PROOF.md) on [Pach–Raz–Solymosi's rigidity conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/50de85f5fa53e4e0463b4915b4af4b8de460fbd0/results/pach-raz-solymosi-rigidity):

- the two-copy frameworks on 4m points with n²/8 + n/2 bars whose parts on three or more vertices are all flexible;
- the product construction;
- the refutations of Conjecture 7 and Theorem 5 of the source.

The goal of the [mission](https://github.com/1337isnot1337/solved-conjectures/blob/50de85f5fa53e4e0463b4915b4af4b8de460fbd0/integrations/prove2me/missions/pach-raz-solymosi-rigidity) follows. The mission files are not changed.

The status is **complete** (✅). The published Raz–Solymosi theorems are neither proved nor assumed. Where the source comparison uses one, it appears as a stated hypothesis. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/50de85f5fa53e4e0463b4915b4af4b8de460fbd0/results/pach-raz-solymosi-rigidity/FORMALIZATION.md).

## Checks

- `lake build Conjectures.PachRazSolymosiRigidity` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PachRazSolymosiRigidity` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the source page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the statements adversarially against the written pages. It found no false or vacuous statement. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/` and public Lean code (a bounded search). The only Lean found was the mission goal files with a proof placeholder.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
