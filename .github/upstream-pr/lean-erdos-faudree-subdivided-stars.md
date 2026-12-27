## Summary

Proves in Lean, in part, the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/0b61ed577ce1ee4e4a05f45fe53c9d7e996e0138/results/erdos-faudree-subdivided-stars/PROOF.md) on [matching size Ramsey numbers for stars with a subdivided edge](https://github.com/1337isnot1337/solved-conjectures/tree/0b61ed577ce1ee4e4a05f45fe53c9d7e996e0138/results/erdos-faudree-subdivided-stars):

- for every d ≥ 5 and every t, the size Ramsey number is (d+1)t, with no published theorem assumed;
- for every d ≥ 3 the same, assuming the domination theorem of Shan, Sohn, Yuan and Henning as the explicit hypothesis `ShanDominationBound`;
- the four-cycle value, the limit ratio and the other statements listed on the scope page.

The status is **partial** (🟡): for d = 3, 4, and for orders 5 and 6 in the corollary, the proofs depend on that published theorem, which is not formalized. Its statement was matched against abstract text quoted in search results; the full paper was not read. For d ≥ 5 the module uses a deterministic greedy argument in place of the published theorem. The mission goal asks for all d ≥ 3 without a hypothesis, so it is not fully proved; the mission files are not changed. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/0b61ed577ce1ee4e4a05f45fe53c9d7e996e0138/results/erdos-faudree-subdivided-stars/FORMALIZATION.md).

## Checks

- `lake build Conjectures.ErdosFaudreeSubdividedStars` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosFaudreeSubdividedStars` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search). The only Lean found for this result was the mission goal and definitions.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
