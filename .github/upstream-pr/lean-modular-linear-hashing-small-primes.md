## Summary

Proves in Lean the small-prime bounds for [Zamir's modular linear hashing problem](https://github.com/1337isnot1337/solved-conjectures/tree/99e126a5fc11670cf6922e66c86d59cc9bdcb0f8/results/modular-linear-hashing). **This is partial**: the large-prime and real-hashing bounds are not formalized, and the problem remains open.

For a prime $`p>n\ge2`$ and $`n`$ keys, under the hash $`((ua+v)\bmod p)\bmod n`$:

- `expected_max_load`: the average maximum load over all $`(u,v)`$ is at most $`200066\,(p\log 2n)^{1/5}`$.
- `expected_progression_hits`: the matching bound for progressions (equation (1)).
- `expected_max_load_small_prime`: at most $`200066\,n^{1/3-\epsilon/5}(\log 2n)^{1/5}`$ when $`p\le n^{5/3-\epsilon}`$.
- `proposition`, `common_neighbor`, `all_directions`, `all_directions_quarter`: equations (3) and (4) and Theorem 2 of [proof.md](https://github.com/1337isnot1337/solved-conjectures/blob/99e126a5fc11670cf6922e66c86d59cc9bdcb0f8/results/modular-linear-hashing/proof.md).

The namespace is `ModularLinearHashing`. The implicit constants of the source are replaced by explicit, unoptimized ones. No theorem is assumed.

**Not formalized:** Theorem 3 in [large.md](https://github.com/1337isnot1337/solved-conjectures/blob/99e126a5fc11670cf6922e66c86d59cc9bdcb0f8/results/modular-linear-hashing/large.md).

## Checks

- `scripts/verify_lean_target.py` on the new root passes: warnings-as-errors compile, audit of every declaration and kernel replay.
- The theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom. One lemma raises `maxHeartbeats`.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list, and `lean_delta.select` picks delta mode. I did not run the full project audit locally; it is left to CI.
- The status row moves from `docs/lean-status-written.md` to `docs/lean-status.md`; CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `881379f2e4`. The local repository validators pass, and the comparison of `check_github_math.py` with GitHub's renderer passes on the changed result pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh.
- An agent reviewed the statements adversarially against the written proof, including that the hypotheses are satisfiable, and found no mathematical defect. This is not independent human review.

## Search for existing Lean

Coverage of external libraries was incomplete. Upstream `main`, `research` and the open PRs contain no other Lean proof of these bounds.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
