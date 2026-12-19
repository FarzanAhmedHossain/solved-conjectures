## Summary

Complete Lean formalization of [Markov uniqueness conjecture (partial)](results/markov-uniqueness/), a partial-results entry in CONTENTS (no README row). The entry's theorem is fully formalized; the uniqueness conjecture itself remains open.

**Proved, with no hypotheses, with the written constants:**
- `MarkovUniquenessPowerBounds.markoff_collision_power_bounds`: if $`(a,b,M)\ne(c,d,M)`$ are sorted positive solutions of $`x^2+y^2+z^2=3xyz`$, then the odd part $`M/2^{v_2(M)}`$ equals $`EF`$ with $`\gcd(E,F)=1`$ and $`(3M)^{12}\lt256E^{41}`$, $`(3M)^{12}\lt256F^{41}`$; and for $`D=3M\pm2`$, every odd prime $`p`$ and every $`p^e\mid D`$, $`M\le10^{12}(D/p^e)^{11}`$.
- `collision_factors_exceed`, `uniqueness_of_no_split`, `uniqueness_of_companion_test` and `uniqueness_of_large_prime_power`: the stated consequences, sufficient conditions for uniqueness of the maximum.

The companion test allows $`e=0`$ and does not require $`p\mid D`$, so it is slightly stronger than the written statement.

## Checks

- `lake build Conjectures.MarkovUniquenessPowerBounds` succeeds, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`, every submodule before its importers; `replay_plan` accepts the replay list. The status row moved to `docs/lean-status.md` as Complete. CONTENTS, the landing page, the audit or review file, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
