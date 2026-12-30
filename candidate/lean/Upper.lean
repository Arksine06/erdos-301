import Limit
import LocalTest

/-! Finite upper certificates for §1.4, using disjoint dilates. -/
namespace Erdos301Audit
open Filter Finset
open scoped Topology

theorem max_exists (N : ℕ) :
    ∃ k : ℕ, IsGreatest {k | ∃ A ⊆ Icc 1 N, NonemptyFree A ∧ A.card = k} k := by
  classical
  let g := (Icc 1 N).powerset.filter NonemptyFree
  have hg : g.Nonempty :=
    ⟨∅, mem_filter.mpr ⟨mem_powerset.mpr (empty_subset _), by intro a ha; simp at ha⟩⟩
  obtain ⟨A,hA,ha⟩ := exists_max_image g Finset.card hg
  obtain ⟨h1,h2⟩ := mem_filter.mp hA
  refine ⟨A.card, ⟨A, mem_powerset.mp h1,h2,rfl⟩, ?_⟩
  rintro _ ⟨B,hB,hf,rfl⟩
  exact ha B (mem_filter.mpr ⟨mem_powerset.mpr hB,hf⟩)

noncomputable def extremal (N : ℕ) := (max_exists N).choose
theorem extremal_spec : MaxSpec extremal := fun N => (max_exists N).choose_spec

def dilate (b : ℕ) (hb : 0 < b) : ℕ ↪ ℕ :=
  ⟨(fun t => b * t), fun _ _ h => Nat.eq_of_mul_eq_mul_left hb h⟩

theorem restrict_column {A S : Finset ℕ} {b : ℕ}
    (hb : 0 < b) (ha : NonemptyFree A) (hs : ∀ n ∈ S, b*n ∈ A) :
    NonemptyFree S := by
  intro a hA B hB hn he
  let d := dilate b hb
  have hsub : B.map d ⊆ A.erase (b*a) := by
    intro z hz
    obtain ⟨n,hn',rfl⟩ := mem_map.mp hz
    obtain ⟨hne,hmem⟩ := mem_erase.mp (hB hn')
    exact mem_erase.mpr ⟨fun h => hne (d.injective h), hs n hmem⟩
  apply ha (b*a) (hs a hA) _ hsub hn.map
  unfold Rel at he ⊢
  rw [sum_map]
  change (1 : ℚ) / ↑(b * a) = ∑ n ∈ B, (1 : ℚ) / ↑(b*n)
  simpa only [Nat.cast_mul, one_div, mul_inv, mul_sum] using
    congrArg (fun q : ℚ => (b : ℚ)⁻¹ * q) he

def Cost (S : Finset ℕ) (k : ℕ) : Prop :=
  ∀ A ⊆ S, NonemptyFree A → A.card + k ≤ S.card

def Blocks (N : ℕ) (I : Finset ℕ) (S : ℕ → Finset ℕ) (k : ℕ → ℕ) : Prop :=
  (∀ b ∈ I, 0 < b ∧ Cost (S b) (k b) ∧ ∀ a ∈ S b, b*a ∈ Icc 1 N) ∧
  (∀ b ∈ I, ∀ d ∈ I, ∀ a ∈ S b, ∀ c ∈ S d, b*a = d*c → b = d)

theorem finite_upper {N : ℕ} {I : Finset ℕ} {S : ℕ → Finset ℕ} {k : ℕ → ℕ}
    (h : Blocks N I S k) {A : Finset ℕ} (ha : A ⊆ Icc 1 N) (hf : NonemptyFree A) :
    A.card + ∑ b ∈ I, k b ≤ N := by
  let B := fun b => (S b).filter fun a => b*a ∉ A
  let D := fun b => (B b).image fun a => b*a
  have lb (b : ℕ) (hb : b ∈ I) : k b ≤ (D b).card := by
    obtain ⟨hp,hcost,_⟩ := h.1 b hb
    let C := (S b).filter fun a => b*a ∈ A
    have hC := restrict_column (S := C) hp hf (fun _ ht => (mem_filter.mp ht).2)
    have hc := hcost C (filter_subset _ _) hC
    have eq : C.card + (B b).card = (S b).card :=
      card_filter_add_card_filter_not (s := S b) (fun a => b*a ∈ A)
    have ed : (D b).card = (B b).card :=
      card_image_of_injective _ (dilate b hp).injective
    omega
  have sub : I.biUnion D ⊆ Icc 1 N \ A := by
    intro n hn
    obtain ⟨b,hb,hbn⟩ := mem_biUnion.mp hn
    obtain ⟨a,ha',rfl⟩ := mem_image.mp hbn
    obtain ⟨hs,hn'⟩ := mem_filter.mp ha'
    exact mem_sdiff.mpr ⟨(h.1 b hb).2.2 a hs, hn'⟩
  have hdis : (↑I : Set ℕ).PairwiseDisjoint D := by
    intro b hb d hd hne
    apply disjoint_left.mpr
    intro n hn hn'
    obtain ⟨a,ha',rfl⟩ := mem_image.mp hn
    obtain ⟨c,hc,heq⟩ := mem_image.mp hn'
    exact hne (h.2 b hb d hd a (mem_filter.mp ha').1 c (mem_filter.mp hc).1 heq.symm)
  have t := card_le_card sub
  rw [card_biUnion hdis, card_sdiff_of_subset ha] at t
  have u := card_le_card ha
  have v := sum_le_sum lb
  simp at t u
  omega


/-- Supply upper certificates through mandatory deletions, independent of f. -/
def UpperCert (C : ℝ) : Prop :=
  ∀ c : ℝ, C < c → ∃ (U E : ℝ) (V : ℕ), U < c ∧
    ∀ N : ℕ, V ≤ N → ∃ (I : Finset ℕ) (S : ℕ → Finset ℕ) (k : ℕ → ℕ),
      Blocks N I S k ∧ (1-U)*N ≤ (↑(∑ b ∈ I, k b) : ℝ) + E

def LowerCert (C : ℝ) : Prop :=
  ∀ c : ℝ, c < C →
    ∃ (K M : ℕ) (F : ZMod M → ℚ → Prop) (Q D E : ℝ) (V : ℕ),
      0 < M ∧ LocalExclusion K M F ∧ c < Q - D ∧
      ∀ N : ℕ, V ≤ N →
        ∃ (I : Finset ℕ) (A : ℕ → Finset ℕ) (col : ℕ → ℕ) (U : Finset ℕ),
          (∀ i ∈ I, ∀ n ∈ A i, col n = i ∧ Readable N K M F n) ∧
          (∀ i ∈ I, TwoFree (A i)) ∧ Covered N K col U ∧
          (U.card : ℝ) ≤ D * N ∧ Q * N ≤ (↑(∑ i ∈ I, (A i).card) : ℝ) + E

theorem ordinary_of_blocks {C : ℝ} (hl : LowerCert C) (hu : UpperCert C) :
    Tendsto (fun N => (extremal N : ℝ) / N) atTop (𝓝 C) := by
  have h : Approx C := by
    intro c hc
    obtain ⟨K,M,F,Q,D,E,V,hM,ht,hd,hN⟩ := hl c hc
    exact ⟨K,M,F,Q,D,E,V,hM,local_to_long ht,hd,hN⟩
  apply tendsto_order.2
  refine ⟨lower_every_scale extremal_spec h, ?_⟩
  intro c hc
  obtain ⟨U,E,V,hU,hN⟩ := hu c hc
  obtain ⟨l,hl'⟩ := exists_nat_gt (E / (c-U))
  filter_upwards [eventually_ge_atTop V, eventually_ge_atTop l,
    eventually_ge_atTop (1 : ℕ)] with N hV hln hpos
  obtain ⟨I,S,k,hb,hk⟩ := hN N hV
  obtain ⟨A,hA,hf,ha⟩ := (extremal_spec N).1
  have hsize : (extremal N : ℝ) + (↑(∑ b ∈ I, k b) : ℝ) ≤ N := by
    rw [← ha]
    exact_mod_cast finite_upper hb hA hf
  have hcost : E < (N : ℝ) * (c-U) :=
    (div_lt_iff₀ (sub_pos.mpr hU)).mp (hl'.trans_le (by exact_mod_cast hln))
  have hn : (0 : ℝ) < N := by exact_mod_cast (show 0 < N by omega)
  change (extremal N : ℝ) / N < c
  apply (div_lt_iff₀ hn).mpr
  linarith

#print axioms finite_upper
#print axioms ordinary_of_blocks
end Erdos301Audit
