## Summary

Proves in Lean part of the written counterexample to [Mendès France's conjecture on Pisot Cantor sets](https://github.com/1337isnot1337/solved-conjectures/tree/bbaeba8947f5764e33a0954cb57586773e0b17b2/results/mendes-france-pisot-cantor), Problem 10.61 of Bugeaud.

The written theorem gives infinitely many cubic Pisot numbers α > 2 and points ξ of the associated two-digit Cantor set such that (ξαⁿ) is uniformly distributed modulo one.

Proved without hypotheses:

- The cubics X³ − aX² + bX − p of the family have exactly one real root, and it is a Pisot number of degree 3. This holds for a wider range of parameters than in the written theorem.
- For large primes p, the traces used in the written proof have reduced denominators that are exact powers of p. Both lower bounds in (4) of ANGLES.md follow, with explicit constants.
- If a sequence of letters ±1/2 makes the explicit observable Gₙ uniformly distributed modulo one, the corresponding point ξ lies in the Cantor set and (ξαⁿ) is uniformly distributed modulo one.

The status is **partial** (🟡). The existence of such a letter sequence is an explicit hypothesis of `family_uniformPowers_of` and `unbounded_bases_of`. This is the main analytic part of the written proof, and it includes the use of the Baker–Wüstholz theorem. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/bbaeba8947f5764e33a0954cb57586773e0b17b2/results/mendes-france-pisot-cantor/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.MendesFrancePisotCantor` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
