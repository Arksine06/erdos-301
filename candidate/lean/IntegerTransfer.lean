import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Rat.Lemmas
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Card
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Erdős 301, finite transfer §§2.3–2.4. Predicates match Google DeepMind's
301.lean and OpenAI Codex / Cinna Davis, Erdos301Density.lean.
-/
namespace Erdos301Audit
open Finset

def Rel (a : ℕ) (B : Finset ℕ) : Prop :=
  (1 : ℚ) / a = ∑ b ∈ B, (1 : ℚ) / b

def UnitFree (A : Finset ℕ) : Prop :=
  ∀ a ∈ A, ∀ B ⊆ A.erase a, 2 ≤ B.card → ¬ Rel a B

def NonemptyFree (A : Finset ℕ) : Prop :=
  ∀ a ∈ A, ∀ B ⊆ A.erase a, B.Nonempty → ¬ Rel a B

theorem agree (A : Finset ℕ) : UnitFree A ↔ NonemptyFree A := by
  constructor
  · intro h a ha B hb hn he
    by_cases h2 : 2 ≤ B.card
    · exact h a ha B hb h2 he
    obtain ⟨b, rfl⟩ := Finset.card_eq_one.mp (show B.card = 1 by
      have := Finset.card_pos.mpr hn
      omega)
    have hba := (Finset.mem_erase.mp (hb (Finset.mem_singleton_self b))).1
    simp only [Rel, Finset.sum_singleton, one_div] at he
    exact hba (Nat.cast_injective (inv_injective he.symm))
  · intro h a ha B hb h2
    exact h a ha B hb (Finset.card_pos.mp (by omega))

def Poly {R : Type} [CommSemiring R] (x : R) (B : Finset ℕ) (v : ℕ → R) : Prop :=
  ∏ b ∈ B, v b = x * ∑ b ∈ B, ∏ j ∈ B.erase b, v j

theorem clear_denominators {a : ℕ} {B : Finset ℕ} (ha : 0 < a)
    (hb : ∀ b ∈ B, 0 < b) (hr : Rel a B) :
    Poly a B id := by
  have ha' : (a : ℚ) ≠ 0 := by exact_mod_cast ha.ne'
  unfold Rel at hr
  have hmul := congrArg (fun r : ℚ => r * (∏ j ∈ B, (j : ℚ))) hr
  change (1 : ℚ) / a * (∏ j ∈ B, (j : ℚ)) =
    (∑ b ∈ B, (1 : ℚ) / b) * ∏ j ∈ B, (j : ℚ) at hmul
  rw [Finset.sum_mul] at hmul
  have hc : (∏ j ∈ B, (j : ℚ)) = (a : ℚ) * ∑ b ∈ B, ∏ j ∈ B.erase b, (j : ℚ) := by
    calc
      _ = (a : ℚ) * ((1 : ℚ) / a * (∏ j ∈ B, (j : ℚ))) := by field_simp
      _ = _ := by
        rw [hmul]
        congr 1
        apply Finset.sum_congr rfl
        intro b h
        have hne : (b : ℚ) ≠ 0 := by exact_mod_cast (hb b h).ne'
        rw [← Finset.mul_prod_erase B (fun j : ℕ => (j : ℚ)) h]
        field_simp
  unfold Poly
  simp only [id_eq]
  apply Nat.cast_injective (R := ℚ)
  simpa only [Nat.cast_prod, Nat.cast_mul, Nat.cast_sum] using hc

theorem residue {a : ℕ} {B : Finset ℕ} (ha : 0 < a)
    (hb : ∀ b ∈ B, 0 < b) (hr : Rel a B) (M : ℕ) :
    Poly (a : ZMod M) B (fun n => (n : ZMod M)) := by
  have e := clear_denominators ha hb hr
  unfold Poly at *
  simpa only [id_eq, Nat.cast_prod, Nat.cast_sum, Nat.cast_mul] using
    congrArg (fun n : ℕ => (n : ZMod M)) e

/-- Relabeling-invariant. Only the indices of B matter. Labels may repeat. -/
def LongTest (K M : ℕ) (F : ZMod M → ℚ → Prop) : Prop :=
  ∀ (B : Finset ℕ), 3 ≤ B.card → B.card < K →
    ∀ (u : ZMod M) (v : ℕ → ZMod M) (x : ℚ) (y : ℕ → ℚ),
      F u x → (∀ b ∈ B, F (v b) (y b)) →
        x = ∑ b ∈ B, y b → ¬ Poly u B v

def Readable (N K M : ℕ) (F : ZMod M → ℚ → Prop) (n : ℕ) : Prop :=
  n ∈ Icc 1 N ∧ 1 < (N : ℚ) / n ∧ (N : ℚ) / n < K ∧ F n ((N : ℚ) / n)

theorem short_only {N K M : ℕ} {F : ZMod M → ℚ → Prop}
    (ht : LongTest K M F) {a : ℕ} {B : Finset ℕ}
    (ha : Readable N K M F a) (hb : ∀ b ∈ B, Readable N K M F b)
    (hc : 2 ≤ B.card) (hr : Rel a B) : B.card = 2 := by
  have hs : (N : ℚ) / a = ∑ b ∈ B, (N : ℚ) / b := by
    unfold Rel at hr
    simpa only [Finset.mul_sum, ← mul_div_assoc, mul_one] using
      congrArg (fun q : ℚ => (N : ℚ) * q) hr
  have ht' : (B.card : ℚ) < K := by
    calc
      (B.card : ℚ) = ∑ _ ∈ B, (1 : ℚ) := by simp
      _ < ∑ b ∈ B, (N : ℚ) / b :=
        sum_lt_sum_of_nonempty (Finset.card_pos.mp (by omega)) (fun b h => (hb b h).2.1)
      _ < K := hs ▸ ha.2.2.1
  have hbK : B.card < K := by exact_mod_cast ht'
  by_contra hn
  exact ht B (by omega) hbK a (fun b => (b : ZMod M)) _ (fun b => (N : ℚ) / b)
    ha.2.2.2 (fun b h => (hb b h).2.2.2) hs
    (residue (mem_Icc.mp ha.1).1 (fun b h => (mem_Icc.mp (hb b h).1).1) hr M)

def TwoFree (A : Finset ℕ) : Prop :=
  ∀ a ∈ A, ∀ B ⊆ A.erase a, B.card = 2 → ¬ Rel a B

variable {ι : Type} {N K M : ℕ} {F : ZMod M → ℚ → Prop}

/-- Every surviving two-tail relation in the band lies in a single column. -/
def Covered (N K : ℕ) (col : ℕ → ι) (D : Finset ℕ) : Prop :=
  ∀ (a : ℕ) (B : Finset ℕ), a ∈ Icc 1 N → (N : ℚ) / a < K → a ∉ D →
    (∀ b ∈ B, b ∈ Icc 1 N ∧ (N : ℚ) / b < K ∧ b ∉ D) →
    a ∉ B → B.card = 2 → Rel a B → ∀ b ∈ B, col b = col a

theorem assemble (ht : LongTest K M F)
    (I : Finset ι) (A : ι → Finset ℕ) (col : ℕ → ι) (D : Finset ℕ)
    (ha : ∀ i ∈ I, ∀ n ∈ A i, col n = i ∧ Readable N K M F n)
    (h₂ : ∀ i ∈ I, TwoFree (A i)) (hd : Covered N K col D) :
    ∃ W ⊆ Icc 1 N, NonemptyFree W ∧ (∑ i ∈ I, (A i).card) ≤ W.card + D.card := by
  let W := I.biUnion A \ D
  have hw : ∀ n ∈ W, n ∉ D ∧ Readable N K M F n ∧ col n ∈ I ∧ n ∈ A (col n) := by
    intro n hn
    obtain ⟨hmem, hnD⟩ := mem_sdiff.mp hn
    obtain ⟨i, hi, hni⟩ := mem_biUnion.mp hmem
    obtain ⟨hc, hr⟩ := ha i hi n hni
    rw [hc]
    exact ⟨hnD, hr, hi, hni⟩
  have dis : (↑I : Set ι).PairwiseDisjoint A := by
    intro i hi j hj hij
    exact Finset.disjoint_left.mpr (fun {n} hni hnj =>
      hij ((ha i hi n hni).1.symm.trans (ha j hj n hnj).1))
  refine ⟨W, fun n hn => (hw n hn).2.1.1, (agree W).mp ?_, ?_⟩
  · intro a aW B hB hc hr
    obtain ⟨aD, ra, ai, aa⟩ := hw a aW
    obtain ⟨bW, ab⟩ := subset_erase.mp hB
    have hcard := short_only ht ra (fun b hb => (hw b (bW hb)).2.1) hc hr
    have same := hd a B ra.1 ra.2.2.1 aD
      (fun b hb => by
        obtain ⟨bD, rb, _⟩ := hw b (bW hb)
        exact ⟨rb.1, rb.2.2.1, bD⟩) ab hcard hr
    refine h₂ (col a) ai a aa B (subset_erase.mpr ⟨?_, ab⟩) hcard hr
    intro b hb
    rw [← same b hb]
    exact (hw b (bW hb)).2.2.2
  · rw [← Finset.card_biUnion dis]
    exact Finset.card_le_card_sdiff_add_card

#print axioms assemble
end Erdos301Audit
