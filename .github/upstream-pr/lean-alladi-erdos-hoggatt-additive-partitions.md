## Summary

Proves in Lean Theorems 1–3 of the [written proof](https://github.com/1337isnot1337/solved-conjectures/blob/5f37d65ee36653d8ba9826e70c59943f3d962608/results/alladi-erdos-hoggatt-additive-partitions/PROOF.md) for [Alladi–Erdős–Hoggatt on unique partitions](https://github.com/1337isnot1337/solved-conjectures/tree/5f37d65ee36653d8ba9826e70c59943f3d962608/results/alladi-erdos-hoggatt-additive-partitions):

- a saturated set of sums determines its partition up to exchanging the classes exactly when every positive length in its arithmetic closure has a successor at most twice as large;
- the component minima and the number of partitions, the conflict criteria for avoidability and saturation, and the periodic example.

The goal of the [mission](https://github.com/1337isnot1337/solved-conjectures/blob/5f37d65ee36653d8ba9826e70c59943f3d962608/integrations/prove2me/missions/alladi-erdos-hoggatt-additive-partitions) follows from `unique_iff_length_gaps` after rewriting the closed lengths. That was checked in a scratch file that is not committed, and the mission files are not changed.

The status is **complete** (✅). Theorems 2 and 3 are proved by the reflection descent described in the review page instead of the word extension, so the word-level steps (palindromic prefixes and Fischler's lemma) are not formalized. Please say if you would mark that partial instead. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/5f37d65ee36653d8ba9826e70c59943f3d962608/results/alladi-erdos-hoggatt-additive-partitions/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.AlladiErdosHoggattPartitions` succeeds under the default lakefile (`-M4500`), with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.AlladiErdosHoggattPartitions` with the headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay. `main` then gained one commit; the branch was updated to it, and the README, Markdown, site and script tests were rerun, but the Lean gate was not.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing and review pages, the verification guide and `HISTORY.md` are updated.
- An agent reviewed the statements adversarially against every claim of the written pages. It found no error or vacuous statement and supplied short lemmas for small gaps, which are added. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, open pull requests and issues, the research branch, `lean/`, `integrations/` and public Lean code. The only Lean found was the mission goal files with proof placeholders.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
