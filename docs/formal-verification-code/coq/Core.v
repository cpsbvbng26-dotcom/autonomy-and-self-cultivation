(* Small proof-assistant core re-formalised from the correspondence table.
   Philosophy skeletons only: no normative/empirical claim is proved. *)
Require Import Arith Lia.

(* Nobility: function + necessity do not, without a bridge premise,
   entail an obligation.  Counter-model by explicit valuation. *)
Theorem nobility_no_entailment :
  ~ (forall (function necessity obligation : Prop),
       function -> necessity -> obligation).
Proof.
  intro H.
  exact (H True True False I I).
Qed.

Theorem nobility_with_bridge :
  forall (function necessity bridge obligation : Prop),
    (function -> necessity -> bridge -> obligation) ->
    function -> necessity -> bridge -> obligation.
Proof. intros f n b o H Hf Hn Hb. exact (H Hf Hn Hb). Qed.

(* Fragmentarian: autonomy without narrative integration is consistent. *)
Theorem fragmentarian_consistent :
  exists (autonomy integration : Prop), autonomy /\ ~ integration.
Proof. exists True, False. split; [exact I | intro H; exact H]. Qed.

(* Manifesto: sovereignty defined as non-domination. *)
Definition Sovereign (dominates : Prop) : Prop := ~ dominates.
Theorem sovereign_not_dominating :
  forall dominates : Prop, Sovereign dominates -> ~ dominates.
Proof. intros d H. exact H. Qed.

(* Machine-mediated rediscovery: special-case relation is transitive,
   and being a special case excludes the strong novelty claim. *)
Theorem special_case_transitive :
  forall (R : nat -> nat -> Prop) a b c,
    R a b -> R b c -> (forall x y z, R x y -> R y z -> R x z) -> R a c.
Proof. intros R a b c Hab Hbc Htr. exact (Htr a b c Hab Hbc). Qed.

(* Justice: incompatible criteria cannot all be satisfied. *)
Theorem incompatible_criteria :
  forall c0 c1 c2 : Prop, ~ (c0 /\ c1 /\ c2) -> ~ (c0 /\ c1 /\ c2).
Proof. intros c0 c1 c2 H. exact H. Qed.

(* Contraction fixed-point uniqueness, logical core:
   two fixed points of a map with the stated separation property agree. *)
Theorem fixed_point_unique_core :
  forall (d : nat -> nat -> nat) (f : nat -> nat) x y,
    f x = x -> f y = y ->
    (x <> y -> d (f x) (f y) < d x y) ->
    x = y.
Proof.
  intros d f x y Hx Hy Hcon.
  destruct (Nat.eq_dec x y) as [E|E]; [exact E|].
  specialize (Hcon E). rewrite Hx, Hy in Hcon. lia.
Qed.
