## Summary

Formalizes the written proof on [amenable groups that are not elementary](https://github.com/1337isnot1337/solved-conjectures/tree/9a107219edc844e4df5771bd4fca0b145ecdc3a7/results/amenable-non-elementary-group). The status is **complete** (✅): no published theorem is assumed.

Elementary groups in the sense of Wesolek are the totally disconnected locally compact second countable groups that can be built from profinite and discrete groups by extensions, closed subgroups, quotients and directed unions of open subgroups.

**Proved**

- For every prime p there is a compactly generated amenable group of this kind that has an open pro-p subgroup and is not elementary. This is the negative answer to Problem 9.6 of Caprace and Monod.
- Every totally disconnected second countable group in the smallest class that contains the compact groups and the discrete amenable groups and has the same closure properties is elementary. So the answer to Problem 19.107 of the Kourovka Notebook is negative too.
- Corollary 3: either Problem 9.2 of Caprace and Monod has a negative answer, or for every prime p some amenable group with an open pro-p subgroup is non-discrete, compactly generated and topologically simple.
- All numbered lemmas of the note, and Proposition 8 on elementary amenable groups of arbitrarily large countable rank.

**Standard results proved on the way**

- The closure properties of elementary groups and of the decomposition rank, the Kunen–Martin theorem, and the fact that finite-dimensional representations separate the points of a compact group.

**Different from the text**

- Lemma 10 projects along a closed subgroup instead of tuples of generators.
- Proposition 2 uses neither the Kakutani–Kodaira theorem nor the Gleason–Yamabe theorem.

**Not covered**

- The informal remarks in the last section of the note.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/9a107219edc844e4df5771bd4fca0b145ecdc3a7/results/amenable-non-elementary-group/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.AmenableNonElementaryGroup` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
