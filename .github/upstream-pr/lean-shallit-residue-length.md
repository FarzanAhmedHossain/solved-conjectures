## Summary

Proves in Lean the residue-length lemma of [Shallit's divisibility problem for finite automata](https://github.com/1337isnot1337/solved-conjectures/tree/bec5fca28d3e6b16a94f7e4109ffe3ba8e6b0cf4/results/shallit-divisibility). The entry had no Lean work before. The status is **partial**.

A deterministic partial automaton on a finite state set reads digits in base $`k`$, first digit most significant, with leading zeros allowed wherever the transitions allow them.

- `shallit_residue_length`: for $`k\ge2`$ and $`N`$ states there is a constant $`D`$, chosen before the automaton and the modulus, such that for every automaton, every start and end state, every modulus $`M\gt1`$ coprime to $`k`$ and every accepting word $`w`$ there is an accepting word $`w'`$ with the same endpoints, the same value modulo $`M`$ and length at most $`D\cdot\mathrm{ord}_M(k)`$.
- `residue_length_fintype`: the same statement for any finite state type, with the explicit constant $`D=N(N+1)+N^2k^N+4Nk^{2N}`$.

**Proof:** as in the written page. A path through a branching state gets $`K-1`$ passes of $`r`$ blocks inserted, using $`K^r\equiv1`$. A path that avoids branching states is cut into walks inside one component and forward edges, and consecutive cycle copies are removed in multiples of $`r(K-1)`$, by induction on the number of states reachable from the start.

**What is not covered:** the arbitrary-modulus extension in the last paragraph of the written page (moduli not coprime to $`k`$), the regular-divisor classification, the lower bounds and the unrestricted problem. See the new page [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/bec5fca28d3e6b16a94f7e4109ffe3ba8e6b0cf4/results/shallit-divisibility/FORMALIZATION.md).

## Checks

- `lake build Conjectures.ShallitResidueLength` succeeds under the default lakefile (`-M4500`), about 1000 lines, with narrow imports.
- The two audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ShallitResidueLength` with both theorems required, passes: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. The entry is not in the README results table, so the README is unchanged. `CONTENTS.md`, `docs/lean-status.md`, `docs/lean-status-written.md`, the landing page, the verification guide and `HISTORY.md` are updated. The Markdown checks, the site build and site check and the math check on the changed pages pass locally.
- An agent reviewed the formalization adversarially against the written lemma: definitions, the quantifier order of the constant, junk cases and the scope page. It found no defect and suggested four wording fixes, which are applied. This is not independent human review.

## Search for existing Lean

Before starting and again before submitting I checked upstream `main`, the open pull requests, `integrations/mission-proofs` and `integrations/prove2me`. No Lean file or open pull request covers this entry.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
