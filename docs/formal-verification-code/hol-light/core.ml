open Hol_lib;;

(* Philosophy core, logical skeleton only.
   Checked claims are implications / countermodels / consistency of
   definitions and premises.  No normative or empirical claim itself
   (e.g. that any obligation actually holds) is proved here.
   Variable names: fnc = function, nec = necessity, obl = obligation,
   brg = bridge premise, aut = autonomy, intg = integration,
   dom = domination. *)

(* 1. No entailment without a bridge premise:
      function and necessity alone do not entail obligation. *)
let NOBILITY_NO_ENTAILMENT = prove
 (`~(!fnc nec obl. fnc ==> nec ==> obl)`,
  MESON_TAC[]);;
print_string "proved 1 nobility_no_entailment\n";;

(* 2. Entailment with an explicit bridge premise. *)
let NOBILITY_WITH_BRIDGE = prove
 (`!fnc nec brg obl.
     (fnc ==> nec ==> brg ==> obl) ==>
     fnc ==> nec ==> brg ==> obl`,
  MESON_TAC[]);;
print_string "proved 2 nobility_with_bridge\n";;

(* 3. Fragmentarian autonomy is consistent:
      autonomy without integration is satisfiable. *)
let FRAGMENTARIAN_CONSISTENT = prove
 (`?aut intg. aut /\ ~intg`,
  MESON_TAC[]);;
print_string "proved 3 fragmentarian_consistent\n";;

(* 4. Sovereignty as non-domination. *)
let sovereign = new_definition
  `sovereign dom <=> ~dom`;;

let SOVEREIGN_NOT_DOMINATING = prove
 (`!dom. sovereign dom ==> ~dom`,
  MESON_TAC[sovereign]);;
print_string "proved 4 sovereign_not_dominating\n";;

let SOVEREIGN_IFF_NOT_DOMINATING = prove
 (`!dom. sovereign dom <=> ~dom`,
  MESON_TAC[sovereign]);;
print_string "proved 5 sovereign_iff_not_dominating\n";;

(* 5. Special-case relation: transitivity from a transitivity premise. *)
let SPECIAL_CASE_TRANSITIVE = prove
 (`!(R:A->A->bool) a b c.
     R a b ==> R b c ==>
     (!x y z. R x y ==> R y z ==> R x z) ==>
     R a c`,
  MESON_TAC[]);;
print_string "proved 6 special_case_transitive\n";;

print_string "ALL_CORE_THEOREMS_PROVED\n";;
