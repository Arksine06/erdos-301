import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Tactic.Linarith

/-!
§9.3.  Quantitative finite support for two transported infinite bit streams.
Only cylinder probabilities, continuity from above and finite packing
of disjoint events are used.  No countability restriction on Ω.
-/
namespace Erdos301Audit
open Finset Filter
open scoped Topology
abbrev Bits := ℕ → Bool

def Prefix {Ω : Type} (X : Ω → Bits) (z : Bits) (n : ℕ) : Set Ω :=
  {ω | ∀ i < n, X ω i = z i}

def StreamSupport {Ω : Type} (μ : Set Ω → ℝ) (X : Ω → Bits) : Set Bits :=
  {z | ∀ n, 0 < μ (Prefix X z n)}

structure PairLaw {Ω : Type} (μ : Set Ω → ℝ) (X Y : Ω → Bits) (E : Set Ω) where
  mono : ∀ S T, S ⊆ T → μ S ≤ μ T
  collision : ∀ ω ∈ E, X ω = Y ω
  left : ∀ z n, μ (E ∩ Prefix X z n) = μ E * μ (Prefix X z n)
  right : ∀ z n, μ (E ∩ Prefix Y z n) = μ E * μ (Prefix Y z n)
  indep : ∀ z n, μ (Prefix X z n ∩ Prefix Y z n) =
    μ (Prefix X z n) * μ (Prefix Y z n)
  continuity : ∀ z, Tendsto (fun n => μ (Prefix X z n)) atTop (𝓝 (μ {ω | X ω = z}))
  packing : ∀ s : Finset Bits, ∑ z ∈ s, μ {ω | X ω = z} ≤ 1

variable {Ω : Type} {μ : Set Ω → ℝ} {X Y : Ω → Bits} {E : Set Ω}

theorem cylinder_bound (law : PairLaw μ X Y E) (hp : 0 < μ E)
    (z : Bits) (n : ℕ) :
    μ (Prefix X z n) = μ (Prefix Y z n) ∧
      (0 < μ (Prefix X z n) → μ E ≤ μ (Prefix X z n)) := by
  have he : E ∩ Prefix X z n = E ∩ Prefix Y z n := by
    ext ω
    by_cases hw : ω ∈ E
    · simp [Prefix, hw, law.collision ω hw]
    · simp [hw]
  have he' : μ (Prefix X z n) = μ (Prefix Y z n) := by
    apply mul_left_cancel₀ hp.ne'
    rw [← law.left, he, law.right]
  refine ⟨he', fun hpos => ?_⟩
  have sub : E ∩ Prefix X z n ⊆ Prefix X z n ∩ Prefix Y z n := by
    intro ω hw
    exact ⟨hw.2, (show ω ∈ E ∩ Prefix Y z n from he ▸ hw).2⟩
  have h := law.mono _ _ sub
  rw [law.left, law.indep, ← he'] at h
  exact le_of_mul_le_mul_right h hpos

theorem finite_streams (law : PairLaw μ X Y E) (hp : 0 < μ E) :
    ∃ s : Finset Bits, (↑s : Set Bits) = StreamSupport μ X ∧
       (s.card : ℝ) * μ E ≤ 1 ∧ ∀ z ∈ s, μ E ≤ μ {ω | X ω = z} := by
  classical
  have atomic : ∀ z ∈ StreamSupport μ X, μ E ≤ μ {ω | X ω = z} := by
    intro z hz
    exact ge_of_tendsto (law.continuity z)
      (Eventually.of_forall fun n => (cylinder_bound law hp z n).2 (hz n))
  have count (s : Finset Bits) (hs : (↑s : Set Bits) ⊆ StreamSupport μ X) :
      (s.card : ℝ) * μ E ≤ 1 := by
    calc
      _ = ∑ _ ∈ s, μ E := by simp
      _ ≤ ∑ z ∈ s, μ {ω | X ω = z} := sum_le_sum (fun z hz => atomic z (hs hz))
      _ ≤ _ := law.packing s
  have fin : (StreamSupport μ X).Finite := by
    by_contra h
    obtain ⟨m,hm⟩ := exists_nat_gt (1 / μ E)
    obtain ⟨s,hs,hcard⟩ := Set.Infinite.exists_subset_card_eq h m
    have bad := count s hs
    rw [hcard] at bad
    exact (not_lt_of_ge bad) ((div_lt_iff₀ hp).mp hm)
  refine ⟨fin.toFinset, fin.coe_toFinset, count _ (by simp), fun z hz => ?_⟩
  exact atomic z (by simpa using hz)

#print axioms finite_streams
end Erdos301Audit
