## Summary

Complete Lean formalization of the [proof of Sagan–Wilson’s plactic centralizer conjecture](results/sagan-wilson-plactic/), both clauses, with no assumed theorem. Let $`u`$ be a word on the positive integers with largest letter $`m`$, and let $`C(w)`$ be the set of words that commute with $`w`$ in the plactic monoid.

- `alphabet_only_threshold`: a word commutes with $`u^k`$ if and only if it commutes with $`u^l`$, for all $`k,l\ge m(m+1)/2+2`$. This is the cutoff of the written proof.
- `centralizer_power_eq_iUnion`: for $`k\ge m(m+1)/2+2`$, $`C(u^k)=\bigcup_{a\ge1}C(u^a)`$.
- `sagan_wilson_stability`: the sets $`C(u^k)`$ are equal for all $`k`$ beyond the cutoff.
- `kEq_of_W_eq`: the tropical representation separates plactic classes.

The written proof cites the faithful tropical representation of Johnson and Kambites. The module proves the parts that are needed, for words on the positive integers: invariance under both Knuth relations, and faithfulness through column insertion and semistandard tableaux.

The first two theorems close the repository's own Prove2Me goal for this result (`integrations/prove2me/missions/sagan-wilson-plactic/goal.lean`) as stated. This was checked in a scratch file. This PR does not change the mission files.

**Differences from the written proof:**

- A set of letters is encoded by its counting function, so no alphabet or subset size is fixed.
- One sufficiently large exponent replaces the constants for pairs of subsets.

**Not claimed:** the sharper threshold proposed by Sagan and Zhao for packed words, which the written proof does not claim either. See [FORMALIZATION.md](results/sagan-wilson-plactic/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 25 seconds. The imports are narrow, not `import Mathlib`.
- All 4 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (265) and changes from ⬜ to ✅. The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md`. CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `6d16e30092`. The local repository validators pass. `check_github_math.py` is left to CI. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `results/sagan-wilson-plactic/check.py` passes.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file, with two follow-up rounds. The findings were descriptions in the comments and the scope page and outdated status lines, all corrected here. This is not independent human review.

## Search for existing Lean

The project and web searches were made before writing. The search of the large libraries was made afterwards, through their public web pages.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package: Knuth equivalence, plactic monoid, insertion, Greene | `SaganWilsonPlacticMode*`, on the separate coefficient-mode conjecture, defines row insertion for counting and has no Knuth relations | not reused; column insertion fits the representation better |
| Pinned Mathlib: Knuth relations, plactic monoid, Schensted insertion, Greene's theorem | no match; only the definition of `SemistandardYoungTableau` | written here |
| Web search: a Lean proof of the target | mathematical papers only | |
| Web search: a formal proof of the ingredients | Hivert's library in Rocq ([arXiv:2412.04864](https://arxiv.org/abs/2412.04864)) covers Robinson–Schensted, the plactic congruence and Greene's invariants | different system; not reused |
| `integrations/prove2me` and `integrations/mission-proofs` | the goal, with no solution | proved here |
| [PaperLib `Plactic/Centralizer.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Plactic/Centralizer.lean) | states this conjecture as `SaganWilsonStabilityConjecture` and calls it open. No proof in the first 70% of the file, which is what could be read | same statement as `sagan_wilson_stability`; proved here |
| [Formalized arXiv:2512.21401](https://github.com/google-deepmind/formal-papers-2025/tree/main/arxiv/2512.21401) (Sagan–Zhao) | two-letter words and permutation words | special cases only |
| PaperLib [`Plactic`](https://github.com/google-deepmind/formal-papers/tree/main/PaperLib/Combinatorics/Plactic) and [`Young`](https://github.com/google-deepmind/formal-papers/tree/main/PaperLib/Combinatorics/Young), [TauCeti](https://github.com/TauCetiProject/TauCeti) and [CSLib Frontier](https://github.com/cslib-community/cslib-frontier) tableau folders | Knuth equivalence through insertion tableaux, Greene's theorem for rows, the RSK correspondence | found after the module was finished; not used |
| [OpenAI's collection](https://github.com/openai/math), [Lean Pool](https://github.com/LeanPool/lean-pool), Open Math Agents, Principia Math, Formalpedia: catalogues and README files | no matching title | weak evidence, since the files themselves were not searched |
| [Solved by Cinna on Prove2Me](https://prove2.me/collections/solved-by-cinna), 22 December 2026 | this mission is open, with no submission | |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
