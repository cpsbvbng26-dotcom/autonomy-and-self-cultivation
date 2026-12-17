{-# OPTIONS --safe #-}
module Core where

-- Philosophy core, logical skeleton only.
-- Checked claims are implications / countermodels / consistency of
-- definitions and premises.  No normative or empirical claim itself
-- (e.g. that any obligation actually holds) is proved here.
-- Self-contained: only Agda.Builtin, no standard library needed.

open import Agda.Builtin.Unit
open import Agda.Builtin.Equality
open import Agda.Primitive

data ⊥ : Set where

¬_ : {ℓ : Level} → Set ℓ → Set ℓ
¬ A = A → ⊥

record _×_ (A B : Set) : Set where
  constructor _,_
  field fst : A
        snd : B

-- 1. No entailment without a bridge premise.
--    Function and necessity alone do not entail obligation:
--    countermodel with f = n = ⊤ and o = ⊥.
nobility-no-entailment : ¬ ((f n o : Set) → f → n → o)
nobility-no-entailment H = H ⊤ ⊤ ⊥ tt tt

-- 2. Entailment with an explicit bridge premise.
nobility-with-bridge :
  (f n b o : Set) → (f → n → b → o) → f → n → b → o
nobility-with-bridge f n b o bridge hf hn hb = bridge hf hn hb

-- 3. Fragmentarian autonomy is consistent:
--    a model with autonomy inhabited and integration empty.
data FragmentModel : Set₁ where
  mkFragmentModel :
    (autonomy integration : Set) → autonomy → ¬ integration → FragmentModel

fragment-model : FragmentModel
fragment-model = mkFragmentModel ⊤ ⊥ tt (λ x → x)

-- 4. Sovereignty as non-domination (definition, both directions).
Sovereign : Set → Set
Sovereign dominates = ¬ dominates

sovereign-not-dominating : (d : Set) → Sovereign d → ¬ d
sovereign-not-dominating d h = h

sovereign-of-not-dominating : (d : Set) → ¬ d → Sovereign d
sovereign-of-not-dominating d h = h

-- 5. Special-case relation: transitivity from a transitivity premise.
special-case-transitive :
  (A : Set) (R : A → A → Set) (a b c : A) →
  R a b → R b c →
  ((x y z : A) → R x y → R y z → R x z) →
  R a c
special-case-transitive A R a b c hab hbc trans = trans a b c hab hbc
