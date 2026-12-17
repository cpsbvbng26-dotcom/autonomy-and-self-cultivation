# Isabelle/HOL — philosophy core

- Tool: Isabelle2025-2 (free; obtained as a prebuilt binary from the
  NixOS binary cache, `nixpkgs#isabelle`, upstream
  https://isabelle.in.tum.de/)
- Files: `Core.thy`, `ROOT` (session `Core = HOL`)
- Run: `isabelle build -v -o threads=1 -D .` — exit 0,
  `Core: theory Core.Core 100%`, `Finished Core`, see `check.log`.

## Checked results (6 theorems)

1. `nobility_no_entailment` — function + necessity do not entail
   obligation without a bridge premise.
2. `nobility_with_bridge` — with an explicit bridge premise, the
   obligation follows.
3. `fragmentarian_consistent` — autonomy without integration is
   satisfiable, hence consistent.
4. `sovereign_not_dominating` — sovereignty (defined as
   non-domination) implies non-domination.
5. `sovereign_iff_not_dominating` — equivalence form.
6. `special_case_transitive` — transitivity of the special-case
   relation from a transitivity premise.

Scope: only implications, countermodels and consistency of the
definitions/premises are checked. The normative or empirical claims
themselves are not proved.
