## Summary

Completes the Lean formalization of the [Searles counterexample](https://github.com/1337isnot1337/solved-conjectures/tree/5198da63300918b76f25b8e1041313cbf798e770/results/searles-counterexample). The counterexample, written proof, integer certificate and its first Lean check are by the contributor farilyaz; this adds the geometric part, which was written only.

New module `SearlesFacets` (namespace `Searles`), importing `SearlesCertificate`:

- `flippable_count`: the order has exactly 35 flippable pairs.
- `flip_representable`: every flip is realized by representable weights.
- `closure_region`, `setOf_isFacet`, `chamber_facet_count`, `finrank_chamber`: the chamber in the probability simplex is seven-dimensional and has exactly 35 facets.
- `searles_prediction_false`: both counts exceed the predicted Fibonacci number 34.

No theorem is assumed. The exact maxima on eight atoms are not determined, here or in the written proof. The status moves from partial to complete and the README entry to ✅.

The new `many_facets` appears to match the open mission statement in `integrations/prove2me/`; I did not check that in Lean.

## Checks

- `scripts/verify_lean_target.py` on the new root passes: warnings-as-errors compile, audit of every declaration and kernel replay.
- The theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`, and `lean_delta.select` picks delta mode. I did not run the full project audit locally; it is left to CI.
- The status row, CONTENTS, README, result pages, verification notes and HISTORY are updated.
- The branch is cut from upstream `main` at `881379f2e4`. The local repository validators pass, and the comparison of `check_github_math.py` with GitHub's renderer passes on the changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh.
- An agent reviewed the statements adversarially against the written proof and found the headline covered. This is not independent human review.

## Search for existing Lean

The contributor's external repository (pinned README and its certificate files) proves the pair, flip and wall-witness facts, not the facet statement; not every file there was checked. Upstream `main`, `research` and the open PRs contain no proof of it.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
