## Summary

Proves in Lean both written theorems on [Huang–Kitaev–Pyatkin's de Bruijn graph question](https://github.com/1337isnot1337/solved-conjectures/tree/ffe79b47d5e29711091d1877afe293f703465b84/results/simplified-de-bruijn):

- for n ≥ 4 the graph S_m(n,k) is word-representable for every m and k;
- for n = 3 and m ≥ 1 it is word-representable if and only if k ≤ 4m;
- the 80-vertex graph S_1(3,5) has no semi-transitive orientation;
- the Halldórsson–Kitaev–Pyatkin theorem, that a finite graph is word-representable if and only if it has a semi-transitive orientation, is proved and not assumed.

The status is **complete** (✅) for both theorems. The remarks about m = 0 with n ≤ 3, the colouring computations and other ordered alphabets are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/ffe79b47d5e29711091d1877afe293f703465b84/results/simplified-de-bruijn/FORMALIZATION.md).

## The finite refutation

The case S_1(3,5) uses a unit-propagation refutation found with the SAT solver CaDiCaL. The solver is not trusted. The checker is proved sound in Lean and runs in the kernel with `decide +kernel`, and every input clause is justified in Lean. The certificate differs from the one in `rup.cpp`. It adds two generated files, `Data.lean` and `Cert.lean`, of about 0.9 MB each. `Cert.lean` takes about five minutes to compile.

## Checks

- The four modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.SimplifiedDeBruijn` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay. It took about 11 minutes and 3.4 GB of memory.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems. The open-math-agents Lean file cited on the result page covers one graph, S(4,3), and was not copied.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
