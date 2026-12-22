## Summary

Completes the Lean proof of [Dukes's Conjecture 5.6](https://github.com/1337isnot1337/solved-conjectures/tree/d88414ff4b2e2b9b24e8fc7b89170dad883af219/results/dukes-revstack) on revstack sorting. For $`n\ge3`$, the descent polynomials of the permutations of sizes $`n`$ and $`n+1`$ that are sorted by $`n-2`$ and $`n-1`$ revstack passes have a simple root at zero and otherwise simple negative roots, and the negative roots strictly interlace. The enumeration for every order, the transitions from $`3\to4`$ through $`127\to128`$ and the induction step were already in Lean. The new modules prove the missing estimate for every $`n\ge128`$.

- `dukes_conjecture`: strict interlacing for every $`n\ge3`$, with no hypothesis.
- `negative_roots_interlace`: the same in the form of the [Prove2Me mission goal](https://github.com/1337isnot1337/solved-conjectures/blob/d88414ff4b2e2b9b24e8fc7b89170dad883af219/integrations/prove2me/missions/dukes-revstack/goal.lean). `Mission.revPoly_eq` shows that the mission's polynomial, defined through a sorting map with a fuel argument, equals the one used here. I checked separately that the theorem proves that goal with the mission's own definitions.
- `remainderDominated`: the strict inequality at every negative root that the induction step needs, for every $`n\ge128`$.

**Differences from the written proof:** with $`x=-e^{-t}`$ the estimate splits into $`t^2\le9n`$, where the pair of poles nearest to $`t`$ dominates, and $`t^2\ge9n`$, where one term of an alternating exponential series and its two neighbours dominate. The pole expansion is not proved by a contour integral. It comes from the modules on Rossi's permutohedron conjecture, which use the same Eulerian recurrence. Near the poles Lean works with real and imaginary parts instead of an angle, so the constants differ, and negative $`t`$ is handled by reflecting the logistic derivatives.

**Not formalized:** nothing of the written result. The degenerate case $`n=2`$ and Dukes's separate conjectures on general revstack real-rootedness and on sorting are not claimed. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/d88414ff4b2e2b9b24e8fc7b89170dad883af219/results/dukes-revstack/FORMALIZATION.md).

## Checks

- `lake build` of the new modules succeeds under the default lakefile (`-M4500`) in about 90 seconds for the six files together. The imports are narrow, not `import Mathlib`.
- All 4 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with six new modules. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (275) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `check.py` and a kernel replay of the six new modules pass. I did not wait for a local replay of the 65 older modules that they import.
- An agent reviewed the formalization adversarially against the written proof and read the Lean files. It found no error in the statements or proofs. Its remarks were about the range of one inequality in a docstring and on the scope page, which is corrected, and about an older page that this PR updates. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package, `DukesRevstack*` | the enumeration, 125 transitions and the induction step from `RemainderDominated n` | imported and not changed |
| Shared package, `RossiPermutohedron*` | for the same Eulerian recurrence, the exponential series, the expansion over the odd poles for $`t\gt0`$ and the reflection. Its bound for the far poles is too weak here by a constant factor | imported; a sharper bound is written |
| Pinned Mathlib | binomial and series lemmas, no Eulerian polynomials or polylogarithms | used |
| [TauCeti](https://github.com/TauCetiProject/TauCeti) and [RealRooted](https://github.com/PerAlexandersson/RealRooted) | Eulerian numbers, derivatives of the sigmoid, and interlacing for many Eulerian-type families. No estimate at zeros and no entry for this family in the parts that were read | not used |
| [Prove2Me mission](https://prove2.me/missions/Strict_interlacing_of_the_penultimate-pass_revstack_descent_polynomials) | open, with no submissions | its goal is restated and proved |
| PaperLib, OpenAI's collection, Lean Pool, the formalized papers of 2014, GitHub repository search and web search, as far as the pages could be read | no Lean proof of the conjecture | |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
