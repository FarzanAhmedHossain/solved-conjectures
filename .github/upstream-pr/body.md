## Summary

Adds a **partial** Lean formalization of [`results/ryser-brualdi-stein`](https://github.com/1337isnot1337/solved-conjectures/tree/main/results/ryser-brualdi-stein) (ProofAtlas 491, issue 2443). It covers result 2, the [last binary extension](https://github.com/1337isnot1337/solved-conjectures/blob/main/results/ryser-brualdi-stein/README.md#last-binary-extension) theorem, with its counting and packing consequences.

Module `lean/Conjectures/RyserBrualdiSteinPartial.lean` (884 lines, one file). Throughout, D is a 2-plex whose cell graph is connected (Mathlib's `SimpleGraph.Connected`), w ∈ D, and every order-two block is Latin.

- `card_blockNearTransversals`: there are exactly $2^{m+1}$ partial transversals of the binary extension that use one cell in each block over $D\setminus\{w\}$ and none elsewhere.
- `IsBlockNearTransversal.isNearTransversal`: each of them is a near-transversal of the order-$2m$ extension.
- `exists_four_disjoint_blockNearTransversals`: four of them are pairwise disjoint and together cover those blocks.
- `card_blockNearTransversals_all` and `le_card_nearTransversals`: at least $2m\cdot 2^{m+1}$ near-transversals in all, the README count with $b=Q=1$.
- `exists_nearTransversal_of_connected_twoPlex`: every binary extension of a Latin square with a connected 2-plex is Latin and has a near-transversal.
- `twoDiagonals_connected_twoPlex` and `binaryExtension_cyclic_prime`: the cyclic example of prime order p, including p = 2.

**Not covered:** the affine transfer theorem, the Hamiltonian lifts, the towers (result 3, including $4bQ$ with $Q>1$ and the group-table consequences), and the packing of $\lfloor p/2\rfloor$ disjoint 2-plexes. The status row is therefore **Partial**.

There is no `sorry`, custom axiom or `native_decide`. `#print axioms` gives `[propext, Classical.choice, Quot.sound]` for all 8 main theorems.

## Integration

- Registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` (8 names) and `scripts/verify_lean.sh`.
- Moved the row from `docs/lean-status-written.md` to the `docs/lean-status.md` table as **Partial**, and updated that file's prose section for this result.
- Also updated: the landing page's `Lean status` (now partial), `CONTENTS.md`, `docs/verification.md` and `HISTORY.md`. Added `results/ryser-brualdi-stein/FORMALIZATION.md`.

## Checks run locally

- `lake build Conjectures.RyserBrualdiSteinPartial` succeeded (3155 jobs) under the lakefile's default `-M4500`, and the file compiles with `-DwarningAsError=true`.
- An adversarial review recompiled the file, audited the axioms and checked the definitions against the written theorem. Its nits are addressed: the redundant `[Nonempty α]` is removed. The theorems do not need the base square to be Latin, except where the extension is claimed Latin.
- `check_readme_verification.py`, `check_lean_docs.py`, `test_build_site.py`, `build_site.py` + `check_site.py _site`, `test_verify_lean_config.py`, `test_lean_workflow.py`, `plan_accepted_lean.py --self-test` and the scripts unittest suite all passed. `check_github_math.py` could not run locally (no access to GitHub's Markdown API), so it is left to CI.
- Before opening this PR I checked `main` and all open PRs: no other PR adds a Lean development for this result.

The written proofs and review status are unchanged; this adds Lean verification only.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
