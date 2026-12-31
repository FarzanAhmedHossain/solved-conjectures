This adds a partial Lean proof for the [non-main spectral width result](https://github.com/1337isnot1337/solved-conjectures/blob/main/results/kelly-ulam-nonmain-spectral-width/README.md) on the Kelly–Ulam reconstruction conjecture.

`NonMainSpectralWidth.isomorphic_of_narrow_nonmain`: two graphs on `n ≥ 3` vertices with the same walk vectors, whose adjacency matrices are both within `r` of `c` on the orthogonal complement `K` with `(n-1) r² < n`, are isomorphic. With `r = δ/2` this is the written bound `δ < 2√(n/(n-1))`.

**Not proved.** That two graphs with the same vertex deck have the same walk vectors and the same spectrum on `K` is assumed: it rests on Tutte's characteristic polynomial reconstruction and rooted walk reconstruction. So this is the switching step, not a reconstruction theorem. The `δ < √6` variant and the pruning criterion are also not formalized.

**A shorter route.** The written proof uses Ryser's interchange theorem. Each column of the difference matrix has at most one entry of each sign, so a single transposition always reduces the number of mismatched edges, and Ryser is not needed.

**Checks.** The module builds under the pinned toolchain. The targeted gate reports only `propext`, `Classical.choice` and `Quot.sound` and replays it in the kernel. The documentation checks and a local site build pass. Hosted checks are pending. No independent review.

**Existing work.** We searched every branch and found no Lean for this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
