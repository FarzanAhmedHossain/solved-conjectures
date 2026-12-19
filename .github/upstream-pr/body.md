## Summary

Partial Lean formalization of [Harary’s edge reconstruction conjecture (partial)](results/edge-reconstruction/), a partial-results entry in CONTENTS (no README row). The conjecture itself remains open.

**Definitions:** `edgeDeck G` is the multiset of isomorphism classes of $`G-e`$ over the edges $`e`$ (classes are a quotient of `SimpleGraph V` by `Nonempty (· ≃g ·)`). A counterexample pair has equal edge decks and is not isomorphic.

**Proved, with no hypotheses:**
- `EdgeReconstructionMinDegree.layers_after_stripping`: for such a pair with at least four edges, the stripped graphs (with a labelled copy `H'` of the stripped `H`) still form a counterexample pair without isolated vertices, and parts 1–3 hold for both.
- `first_layer` (part 1): equal minimum degree $`d`$, no edge inside the degree-$`d`$ layer, and the bounds on low neighbours and remaining degree.
- `second_layer_edge` (part 2) and `four_path` (part 3): two adjacent vertices whose remaining degree is $`d`$ force an induced path $`a\,b\,c\,e`$ with $`a,e`$ of degree $`d`$, the stated external neighbour counts, and external neighbours of degree above $`d`$.
- `strip_isolates`, `hist_eq_of_deck`: the deck determines the isolate count, and stripping preserves deck equality.

**Not formalized:** the Laplacian eigenvalue conditions (RESOLVENT.md), the five-position cancellation (REDUCTION.md) and the symmetry bounds.

## Checks

- `lake build Conjectures.EdgeReconstructionMinDegree` succeeds, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`, every submodule before its importers; `replay_plan` accepts the replay list. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the audit or review file, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
