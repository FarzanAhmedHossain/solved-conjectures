## Summary

Complete Lean formalization of [Draganić and Girão’s linear chord question](results/linear-chord-fraction/), README rank 66. Its README emoji changes from ⬜ to ✅.

**Main theorem**

**Lean excerpt**

```lean
theorem linear_chord_fraction (d : ℕ) (hd : 1 ≤ d) (ε : ℝ) (hε : 0 < ε) (g N : ℕ) :
    ∃ (V : Type) (_ : Fintype V) (_ : DecidableEq V) (G : SimpleGraph V) (_ : DecidableRel G.Adj),
      N ≤ Fintype.card V ∧ G.IsBipartite ∧ (∀ v, d ≤ G.degree v) ∧
      (∀ (u : V) (c : G.Walk u u), c.IsCycle → g < c.length) ∧
      ∀ (u : V) (c : G.Walk u u), c.IsCycle → ((chords G c).card : ℝ) < ε * c.length
```

- `IsBipartite`, `degree`, `Walk.IsCycle` and `Walk.length` are Mathlib's own.
- The only new definition is `chords G c`: the edges of `G` with both endpoints on the cycle that are not cycle edges.
- Any girth bound `g` is allowed, which is slightly stronger than the written $`g_0\ge3`$.

**Coverage** follows PROOF.md, in 15 submodules:
- Section 1: the matching lemma (`matching_lemma`). The random bijection is replaced by averaging over all permutations.
- Section 2: the deterministic estimate (`claim`).
- Section 3: the attachment construction and the induction on $`r`$ (`ind_all`).
- Section 4: pruning, the path forest and the chord count.

**Changes from the written argument**, recorded in FORMALIZATION.md:
- Uniform constants replace a subsequence argument.
- Small leaf sets are left unattached.
- The excess update is $`\sigma\mapsto(\sigma+\sigma_{\max})/2`$.

No external theorem enters as a hypothesis.

## Checks

- `lake build Conjectures.LinearChordFraction` succeeds. Every file compiles with `-DwarningAsError=true`.
- The axioms are `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom. One `maxHeartbeats` option in `Attach.lean` only allows more elaboration time.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Complete. CONTENTS, the landing page, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially and found no defect in the statement or the mathematics. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
