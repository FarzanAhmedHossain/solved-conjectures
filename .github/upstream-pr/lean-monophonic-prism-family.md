## Summary

Completes the Lean formalization of the [monophonic product counterexample](https://github.com/1337isnot1337/solved-conjectures/tree/fa5a66041f44fe6c25c40614dd1145b509caec83/results/monophonic-product-nordhaus-gaddum). Before this, Lean had the 45-vertex witness and the complement count for every prism length; the original graph's color formula for longer prisms remained written.

`MonophonicProduct.expanded_prism_family_counterexample`: for every $`s\ge3`$ the graph has $`15s`$ vertices, needs exactly $`\lceil13s/2\rceil`$ independent monophonic colors, its complement exactly $`9s`$, and the product exceeds $`((15s+1)/2)^2`$. No theorem is assumed.

The argument differs from the written one and does not use the Watkins–Mesner theorem: the checked length-three graph sits inside every longer member once three edges are lengthened, so its induced paths lift. Two new modules, `MonophonicPrismLift` and `MonophonicPrismFamily`; existing modules are unchanged.

**Not formalized:** the written general subdivision lemma and the bound for arbitrary 3-connected cubic graphs. The family theorem does not need them. The status moves from partial to complete and the README entry from 🟡 to ✅.

The theorem also appears to imply the `all_prism_lengths` mission statement in `integrations/prove2me/`; I did not check that in Lean.

## Checks

- `scripts/verify_lean_target.py` on the new root passes: every file in the closure compiles with warnings as errors, every declaration is audited and the kernel replay succeeds.
- The theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`, and `lean_delta.select` picks delta mode. I did not run the full project audit locally; it is left to CI.
- The status row, CONTENTS, README, result pages, verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `881379f2e4`. The local repository validators pass, and the comparison of `check_github_math.py` with GitHub's renderer passes on the changed result pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh.
- An agent reviewed the statements adversarially against the written claims and found the headline fully covered. This is not independent human review.

## Search for existing Lean

Upstream `main` has a mission goal statement without proof for this result. The open PRs and `research` contain no proof of the all-length theorem.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
