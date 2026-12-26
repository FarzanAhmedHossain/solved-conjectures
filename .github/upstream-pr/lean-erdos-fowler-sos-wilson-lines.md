## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/97886506e836fbfc8bedcd18c8bfbc1e6437a532/results/erdos-fowler-sos-wilson-lines/PROOF.md) on [Erdős–Fowler–Sós–Wilson's question on finite linear spaces](https://github.com/1337isnot1337/solved-conjectures/tree/97886506e836fbfc8bedcd18c8bfbc1e6437a532/results/erdos-fowler-sos-wilson-lines):

- at least n² + 3n + 1 lines for n at least 3, outside the three exceptional families;
- the classification of equality for n at least 5, with constructions A, B and C as written;
- the disjoint-line bound, its equality cases and the criterion through planes of order n + 1.

The two goals of the [mission](https://github.com/1337isnot1337/solved-conjectures/blob/97886506e836fbfc8bedcd18c8bfbc1e6437a532/integrations/prove2me/missions/erdos-two-designs-line-bound) follow. That was checked in a scratch file that is not committed, and the mission files are not changed.

The status is **complete** (✅). Remarks on earlier literature are not formalized; see [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/97886506e836fbfc8bedcd18c8bfbc1e6437a532/results/erdos-fowler-sos-wilson-lines/FORMALIZATION.md).

## Note on the status file

`docs/lean-status.md` is 84 bytes under its 200 KiB limit with this change. To make room, the new row only links the scope page, and the two rows added by the induced tree and singular radii changes are shortened the same way. Older entries need to move to a linked page before further rows fit.

## Checks

- `lake build Conjectures.ErdosFowlerSosWilsonLines` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosFowlerSosWilsonLines` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the statements adversarially against the written pages. It found two claims stated only in a different form, which are now proved as written. This is not independent human review.

The Lean gate ran one upstream commit earlier. `main` was then merged in; it added a separate module, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/` and public Lean code (a bounded search). The only Lean found was the mission goal files with proof placeholders.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
