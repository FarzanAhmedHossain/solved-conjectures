## Summary

Partial Lean formalization of the [answer to Erdős, Galvin and Hajnal’s Problem 9/C](results/erdos-galvin-hajnal-four-configuration-avoidance/). It proves the positive half from CH and reduces the negative half to a rainbow partition principle. The consistency statements are not formalized, so the independence of the problem is not fully checked.

- `exists_system_of_card_continuum` (ZFC): every set of $`2^{\aleph_0}`$ vertices carries a triple system of chromatic number $`\aleph_1`$ that contains none of $`T_1,T_3,T_4,T_9`$.
- `exists_system_on_omega1_of_CH`: if $`2^{\aleph_0}=\aleph_1`$, there is such a system on $`\omega_1`$. CH is the only hypothesis.
- `exists_twoBounded_coloring`: if a triple system omits $`T_3`$ and $`T_4`$, its vertex pairs have a coloring that uses each color at most twice and leaves no triple rainbow.
- `no_system_on_omega1_of_rainbowPartition`: if every pair coloring of $`\omega_1`$ that uses each color at most twice admits a partition of $`\omega_1`$ into countably many rainbow sets, there is no witness on $`\omega_1`$. The principle is an explicit hypothesis (`RainbowPartition Omega1`).

**Differences from the written proof:**

- One function $`h`$ on $`\omega_1`$ with $`h(\beta)\le\beta`$, for which $`\{\beta:\mu\lt h(\beta)\lt\beta\}`$ is stationary for every $`\mu`$, replaces the splitting into $`\aleph_1`$ stationary sets and the ladders. It comes from the first step of Ulam's matrix argument.
- The recursive selection takes any eligible lower neighbour instead of the least one.
- The system is carried over to every set of size $`2^{\aleph_0}`$, so the CH case is immediate.

**Not formalized:** the consistency of CH and of the rainbow principle (Todorčević's model), the forcing constructions in `PROOF.md`, `ONE-COHEN.md` and `COHEN-PRODUCT.md`, and the sketch for wider finite uniformity. See [FORMALIZATION.md](results/erdos-galvin-hajnal-four-configuration-avoidance/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 5 seconds. The imports are narrow, not `import Mathlib`.
- All 6 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (151) and changes from ⬜ to 🟡. The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md`. CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `a221c339a6`. The local repository validators pass. `check_github_math.py` is left to CI. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file, with two follow-up rounds. The findings were descriptions in the comments and on the scope page, all corrected here. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | no Lean for this result and no definition of $`T_1`$, $`T_3`$ or $`T_9`$. `EGHLinkPathPartition` treats systems that omit $`T_4`$ alone, `EGHShelahGraphAvoidance` has basic facts about countable ordinals, and `SquareBracketPartition` splits $`\omega_1`$ by an Ulam matrix | the first two are followed with credit in the module; the splitting is not needed, since a weaker function is enough |
| Pinned Mathlib | clubs, stationary sets and Fodor's lemma, but no Ulam or Solovay splitting; the cardinal arithmetic for $`2^{\aleph_0}`$ | only the cardinal arithmetic is used |
| [Li's Lean proof for Erdős 593 and 1177](https://github.com/ericlisg/erdos-593-1177-lean) ([arXiv:2606.24882](https://arxiv.org/abs/2606.24882)) | the finite triple systems that occur in every uncountably chromatic system, one forbidden system at a time | a different statement; not used |
| [TauCeti](https://github.com/TauCetiProject/TauCeti) and [PaperLib](https://github.com/google-deepmind/formal-papers) folder listings for set theory, [OpenAI's collection](https://github.com/openai/math) catalogue | nothing on this problem among the names that were visible | weak evidence, since the files were not searched |
| Web search and GitHub repository search | no Lean proof of the target | |
| `integrations/prove2me` and `integrations/mission-proofs` | the mission asks for the full independence statement and has no solution | its pattern definitions agree with the ones here |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
