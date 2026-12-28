## Summary

Proves in Lean the mathematical part of the written results on [thin partitions for permutation groups](https://github.com/1337isnot1337/solved-conjectures/tree/986010775e73cace5a3001cbe944eeab28b97aaa/results/thin-partitions-on-omega), on Problem 6.7 of Banakh and Protasov.

A group G of permutations of ω makes ω a coarse space. The problem asks for an example in ZFC of a group of cardinality ω₁ for which this space is 2-thin but not a union of finitely many thin subsets. The written answer is that ZFC does not decide whether such a group exists.

- Assume Martin's axiom for σ-linked posets and κ dense sets. Then every m-thin set for a permutation group of size at most κ is a union of m thin sets. For countable groups this needs no axiom.
- So no such group exists under this axiom for ω₁ dense sets, and none under Martin's axiom with 𝔠 > ω₁.
- Without any hypothesis there is such a group of cardinality 𝔯. So one of cardinality ω₁ exists if 𝔯 = ω₁, in particular under the continuum hypothesis.
- Kőnig's edge colouring theorem and the theorem of Banakh and Protasov behind the existence part are proved, not assumed.

The status is **partial** (🟡). The independence statement is about ZFC. It also needs the consistency of Martin's axiom with 𝔠 > ω₁ and of the continuum hypothesis, which is quoted and not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/986010775e73cace5a3001cbe944eeab28b97aaa/results/thin-partitions-on-omega/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ThinPartitionsOnOmega` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of the theorem under Martin's axiom. The landing page already links an external Lean proof by Deklan Webster of the existence of the group under the continuum hypothesis. That page describes it as covering this case only. I did not open or copy it.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
