## Summary

Proves in Lean the written theorems on [Petrov's question on distinct pair and triple sums](https://github.com/1337isnot1337/solved-conjectures/tree/f822e3dcd4a8ae30692f43432e8e2ad92d3643a1/results/petrov-pair-triple-sums):

- every set of at least six integers has at least as many triple sums as pair sums with different summands, with the equality cases classified;
- the minimum ratio of the two counts tends to 5/4, with an error of order n^(-1/3);
- for every order k, growth of the number of k-fold sums for large sets, and the upper bound on the limiting minimum ratio from the block examples.

The status is **complete** (✅) for the written theorems. The later-step counterexamples that the pages quote from other authors are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/f822e3dcd4a8ae30692f43432e8e2ad92d3643a1/results/petrov-pair-triple-sums/FORMALIZATION.md). No published theorem is assumed.

## Checks

- `lake build Conjectures.PetrovPairTripleSums` and a strict compile under `-M4500` succeed, with narrow imports.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PetrovPairTripleSums` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the review page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no existing proof.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
