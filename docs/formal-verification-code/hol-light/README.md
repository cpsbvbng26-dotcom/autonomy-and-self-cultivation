# HOL Light — philosophy core

- Tool: HOL Light 3.2.0 (tag Release-3.2.0; free; obtained as a
  prebuilt binary from the NixOS binary cache, `nixpkgs#hol_light`,
  upstream https://hol-light.github.io/)
- File: `core.ml` (`open Hol_lib`, module build)
- Run:
  ```
  hol_light compile core.ml
  hol_light link core.cmx -o core_check
  ./core_check
  ```
  Exit 0, final line `ALL_CORE_THEOREMS_PROVED`, see `check.log`
  (most of the log / ~21 s runtime is HOL Light library
  initialisation, not the core proofs).
  Note: variable names are abbreviated (`fnc`, `nec`, `obl`, `brg`,
  `aut`, `intg`, `dom`) because `function` is an OCaml keyword and
  breaks the term parser.

## Checked results (6)

1. `NOBILITY_NO_ENTAILMENT` — function + necessity do not entail
   obligation without a bridge premise.
2. `NOBILITY_WITH_BRIDGE` — with an explicit bridge premise, the
   obligation follows.
3. `FRAGMENTARIAN_CONSISTENT` — autonomy without integration is
   satisfiable, hence consistent.
4. `SOVEREIGN_NOT_DOMINATING` — sovereignty (defined as
   non-domination) implies non-domination.
5. `SOVEREIGN_IFF_NOT_DOMINATING` — equivalence form.
6. `SPECIAL_CASE_TRANSITIVE` — transitivity of the special-case
   relation from a transitivity premise.

Scope: only implications, countermodels and consistency of the
definitions/premises are checked. The normative or empirical claims
themselves are not proved.
