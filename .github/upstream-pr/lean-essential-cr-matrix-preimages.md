## Summary

Proves in Lean the written results on [matrices preserving essential combinatorial richness](https://github.com/1337isnot1337/solved-conjectures/tree/615606c9ce5d386d5c72bd7b49d426b01dcce803/results/essential-cr-matrix-preimages). They answer Question 1.9 of Debnath.

For a finite rational matrix A and a set C, consider the vectors x such that every entry of Ax lies in C. A set is combinatorially rich (CR) if for every k there is a number of rows for which every array with k columns has a nonempty set of rows whose column sums all land in the set after a common shift. It is essential CR if it belongs to an idempotent ultrafilter all of whose members are CR.

- **Positive integers.** The preimage of every essential CR set is CR exactly when A is image partition regular and Az = 1 (the vector of ones) has a rational solution z. The preimage is then essential CR.
- **Integers.** The same holds with the condition on z alone. For all CR targets the condition is an integral solution z.
- **Debnath's question has a negative answer**, already for the forms x, y, x + y. For an essential CR target the pairs can fail the test with two columns.

The status is **complete** (✅). No published theorem is assumed. The theorem of Hindman and Strauss on preimages of C-sets, which the written proof cites, is proved here. The module reuses SplittingRichSets and JSetsPrescribedDifferences. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/615606c9ce5d386d5c72bd7b49d426b01dcce803/results/essential-cr-matrix-preimages/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.EssentialCrMatrixPreimages` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
