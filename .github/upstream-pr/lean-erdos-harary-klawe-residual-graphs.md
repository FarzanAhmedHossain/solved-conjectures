## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/2d009ce5e79d7a0f8d754b48bd983b890f36c36f/results/erdos-harary-klawe-residual-graphs/PROOF.md) for [Erdős–Harary–Klawe on connected residual graphs](https://github.com/1337isnot1337/solved-conjectures/tree/2d009ce5e79d7a0f8d754b48bd983b890f36c36f/results/erdos-harary-klawe-residual-graphs):

- for n > 2m(m+1), the smallest connected m-K_n-residual graph has (m+1)(n+m) vertices and is unique;
- the bounds on the least cutoff, P(1) = 5, and the constructions that tie or beat the product.

The goal of the [mission](https://github.com/1337isnot1337/solved-conjectures/blob/2d009ce5e79d7a0f8d754b48bd983b890f36c36f/integrations/prove2me/missions/erdos-harary-klawe-connected-residual-graphs) is proved from a scratch file that is not committed; the mission files are not changed.

The status is **complete** (✅). The written pages make no priority claim, since the large-n conclusion was announced earlier; this pull request only adds verification. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/2d009ce5e79d7a0f8d754b48bd983b890f36c36f/results/erdos-harary-klawe-residual-graphs/FORMALIZATION.md) for where the Lean differs from the text and what it does not cover. No gap turned up in the written argument.

## Checks

- `lake build Conjectures.HararyKlaweResidualGraphs` succeeds under the default lakefile (`-M4500`), with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.HararyKlaweResidualGraphs` with the headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay. `main` then gained one commit; the branch was updated to it, and the README, Markdown, site and script tests were rerun, but the Lean gate was not.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing and review pages, the verification guide and `HISTORY.md` are updated.
- An agent reviewed the statements adversarially against every claim of the written pages. It asked for a few small written claims to be stated as theorems, which are added. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, open pull requests and issues, the research branch, `lean/`, `integrations/` and public Lean code (a bounded search). The only Lean found was the mission goal files with proof placeholders.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
