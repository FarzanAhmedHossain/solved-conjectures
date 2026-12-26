## Summary

Proves in Lean the theorems of the [written proof](https://github.com/1337isnot1337/solved-conjectures/blob/99ec73dd0cc5c618068fbec510a24b690f9607d7/results/erdos-irregular-path-hosts/PROOF.md) for [path irregular induced hosts](https://github.com/1337isnot1337/solved-conjectures/tree/99ec73dd0cc5c618068fbec510a24b690f9607d7/results/erdos-irregular-path-hosts), Sections 1–6:

- for every even $`k\ge2`$, every finite simple graph is an induced subgraph of a connected $`k`$-path irregular graph;
- for $`k=2t\ge4`$ one host also works for every odd length up to $`3t-2`$, with the degree and order bounds and the failure example.

`even_induced_host` and `simultaneous_induced_host` have the same statements as the goals of the [even host mission](https://github.com/1337isnot1337/solved-conjectures/blob/99ec73dd0cc5c618068fbec510a24b690f9607d7/integrations/prove2me/missions/erdos-path-irregular-even-host). The mission files are not changed. The length-two case is the 1987 theorem of Alavi, Chartrand, Chung, Erdős, Graham and Oellermann, formalized as an ingredient.

The status is **complete** (✅). A host with no path of length $`k`$ satisfies the condition vacuously; `even_induced_host_nonvacuous` shows the hosts can be chosen to contain one. Results the pages only cite and a few side remarks are not formalized; see [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/99ec73dd0cc5c618068fbec510a24b690f9607d7/results/erdos-irregular-path-hosts/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.ErdosIrregularPathHosts` succeeds under the default lakefile (`-M4500`), about 2,100 lines, with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosIrregularPathHosts` with the headline theorems required, passes: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing and review pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests and the math check on the changed pages pass locally.
- An agent reviewed the statements adversarially against every claim of the written pages. It found each theorem covered and suggested non-vacuity lemmas and wording fixes, which are applied. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, open pull requests and issues, the research branch, `lean/`, `integrations/` and public Lean code. The only Lean found was the mission goal files with proof placeholders.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
