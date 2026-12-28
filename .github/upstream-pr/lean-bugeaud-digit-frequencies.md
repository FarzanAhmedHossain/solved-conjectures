## Summary

Proves in Lean the answer to Bugeaud's Problem 10.41 from the written results on [digit frequencies and badly approximable sets](https://github.com/1337isnot1337/solved-conjectures/tree/41980946bcc1a965c8538d6b77c05a46a8dfc36c/results/bugeaud-digit-frequencies).

Let b ≥ 2 be an integer and p a probability vector on the digits, with entropy H(p).

- The badly approximable numbers whose base-b digits have the frequencies p form a set of Hausdorff dimension H(p)/log b.
- If at least two digits have positive weight, the same holds with bounded count errors and without digits of weight zero. There are explicit compact subsets with a specified constant of bad approximation.
- If one digit has frequency one, the dimension is zero. Every badly approximable number has at least log₂n − O(1) other digits among the first n, and uncountably many numbers attain this up to an error of 2.
- Corollaries: the theorem of Besicovitch and Eggleston for the same frequency sets, and dimension one for the badly approximable simply normal numbers.

This is all of Theorem 1, proved without assumptions.

The status is **partial** (🟡). The other theorems of this result are not formalized: the first-order loss for a specified constant and self-similar sets (Theorem 2), the joint laws (Theorems 3 and 4) and the local covers (Corollary 5). Their proofs use published results on effective equidistribution in spaces of lattices. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/41980946bcc1a965c8538d6b77c05a46a8dfc36c/results/bugeaud-digit-frequencies/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BugeaudDigitFrequencies` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
