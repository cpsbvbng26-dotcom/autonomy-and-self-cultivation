# Agda — philosophy core

- Tool: Agda 2.8.0.2 (free; obtained as a prebuilt binary from the
  NixOS binary cache, `nixpkgs#agda`, Agda itself is upstream
  https://github.com/agda/agda)
- File: `Core.agda` (self-contained, only `Agda.Builtin` /
  `Agda.Primitive`, `--safe` option, no postulates)
- Run: `agda Core.agda` — exit 0, see `check.log`.
  (`LANG=C.UTF-8` recommended for the Unicode identifiers.)

## Checked results (6)

1. `nobility-no-entailment` — function + necessity do not entail
   obligation without a bridge premise (countermodel `⊤, ⊤, ⊥`).
2. `nobility-with-bridge` — with an explicit bridge premise, the
   obligation follows.
3. `fragment-model` — autonomy without integration is inhabited,
   hence consistent.
4. `sovereign-not-dominating` — sovereignty (defined as
   non-domination) implies non-domination.
5. `sovereign-of-not-dominating` — converse direction.
6. `special-case-transitive` — transitivity of the special-case
   relation from a transitivity premise.

Scope: only implications, countermodels and consistency of the
definitions/premises are checked. The normative or empirical claims
themselves are not proved.
