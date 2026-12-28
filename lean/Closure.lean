import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.Positivity

/- Finite substitution for Erdős problem 301. The input is an exact reciprocal identity. -/
namespace Erdos301
open Finset
open scoped Classical

def recip (n : ℕ) : ℚ := 1 / (n : ℚ)

/-- The original finite restriction. Inputs from [1,X] in particular exclude 0. -/
def Safe (A : Finset ℕ) : Prop :=
  ∀ n ∈ A, ∀ B : Finset ℕ, B ⊆ A → n ∉ B → 2 ≤ B.card → (∑ b ∈ B, recip b) ≠ recip n

/-- For n positive, the multiplicative window b/n ∈ Q_T. -/
def Window (T n b : ℕ) : Prop :=
  ∃ a c : ℕ, 0 < c ∧ c ≤ a ∧ a ≤ T ∧ b * c = n * a

def Rough (T m : ℕ) : Prop := ∀ p : ℕ, p.Prime → p ∣ m → T < p

structure Witness (A : Finset ℕ) (T n : ℕ) (B : Finset ℕ) : Prop where
  nonempty : B.Nonempty
  subset : B ⊆ A
  win : ∀ b ∈ B, Window T n b
  total : (∑ b ∈ B, recip b) = recip n

def Represented (A : Finset ℕ) (T n : ℕ) := ∃ B, Witness A T n B
def Multi (A : Finset ℕ) (T n : ℕ) := ∃ B, Witness A T n B ∧ 2 ≤ B.card

noncomputable def H (A : Finset ℕ) (n : ℕ) : ℕ := if n ∈ A then 1 else 0
noncomputable def Bad (A : Finset ℕ) (T n : ℕ) : ℕ := if Represented A T n then 0 else 1
noncomputable def D (A : Finset ℕ) (T n : ℕ) : ℕ := if Multi A T n then 1 else 0

variable {T U g x y n b u v : ℕ} {A B S : Finset ℕ}

theorem Window.ge (w : Window T n b) : n ≤ b := by
  obtain ⟨a,c,hc,hca,_,he⟩ := w
  exact Nat.le_of_mul_le_mul_right ((Nat.mul_le_mul_left n hca).trans_eq he.symm) hc

theorem Window.raise (w : Window T (g*y) b)
    (hx : 0 < x) (hxy : x ≤ y) (hu : y*T ≤ U) : Window U (g*x) b := by
  obtain ⟨a,c,hc,hca,hat,he⟩ := w
  refine ⟨y*a,x*c,Nat.mul_pos hx hc,Nat.mul_le_mul hxy hca,
    (Nat.mul_le_mul_left _ hat).trans hu, ?_⟩
  calc
    b * (x*c) = b*c*x := by ac_rfl
    _ = (g*y*a)*x := by rw [he]
    _ = g*x*(y*a) := by ac_rfl

theorem Rough.coprime (r : Rough T x) (hb : 0 < b) (ht : b ≤ T) :
    x.Coprime b :=
  Nat.coprime_of_dvd fun p hp hpx hpb =>
    (Nat.not_le_of_lt (r p hp hpx)) ((Nat.le_of_dvd hb hpb).trans ht)

/-- Local multipliers may involve high powers of small primes. -/
theorem coprime_small_primes {P : ℕ} (r : Rough P x)
    (small : ∀ p : ℕ, p.Prime → p ∣ u → p ≤ P) : x.Coprime u :=
  Nat.coprime_of_dvd fun p hp hpx hpu => (Nat.not_le_of_lt (r p hp hpx)) (small p hp hpu)

theorem rough_mono {P : ℕ} (r : Rough P x) (h : T ≤ P) : Rough T x :=
  fun p hp hpx => h.trans_lt (r p hp hpx)

/-- A finite support of actual tail multipliers has one common cutoff. -/
theorem support_cap (L : Finset ℕ) (T : ℕ) : ∃ U : ℕ, 1 ≤ U ∧ ∀ m ∈ L, m*T ≤ U := by
  refine ⟨max 1 (L.sup fun m => m*T), le_max_left _ _, fun m hm => ?_⟩
  exact (Finset.le_sup (f := fun m => m*T) hm).trans (le_max_right _ _)

/-- Common scale g need not avoid any prime. The two rough factors may overlap. -/
theorem recover (hg : 0 < g) (rx : Rough T x) (ry : Rough T y)
    (cx : x.Coprime v) (cy : y.Coprime u)
    (wx : Window T (g*(x*u)) b) (wy : Window T (g*(y*v)) b) : x = y := by
  obtain ⟨a,c,hc,hca,hat,hx⟩ := wx
  obtain ⟨d,e,he,hed,hdt,hy⟩ := wy
  have eq : x*(u*(a*e)) = y*(v*(d*c)) := by
    apply Nat.eq_of_mul_eq_mul_left hg
    calc
      g*(x*(u*(a*e))) = g*(x*u)*a*e := by ac_rfl
      _ = b*c*e := by rw [hx]
      _ = b*e*c := by ac_rfl
      _ = g*(y*v)*d*c := by rw [hy]
      _ = g*(y*(v*(d*c))) := by ac_rfl
  apply Nat.dvd_antisymm
  · apply (cx.mul_right ((rx.coprime (he.trans_le hed) hdt).mul_right
      (rx.coprime hc (hca.trans hat)))).dvd_of_dvd_mul_right
    rw [← eq]
    exact Nat.dvd_mul_right _ _
  · apply (cy.mul_right ((ry.coprime (hc.trans_le hca) hat).mul_right
      (ry.coprime he (hed.trans hdt)))).dvd_of_dvd_mul_right
    rw [eq]
    exact Nat.dvd_mul_right _ _

theorem Multi.excludes (m : Multi A T n) (safe : Safe A) (hn : 0 < n) : n ∉ A := by
  obtain ⟨B,w,hB⟩ := m
  intro ha
  apply safe n ha B w.subset _ hB w.total
  intro hb
  have card : 0 < (B.erase n).card := by rw [card_erase_of_mem hb]; omega
  have pos : 0 < ∑ i ∈ B.erase n, recip i := by
    apply sum_pos _ (card_pos.mp card)
    intro i hi
    have hi' := hn.trans_le (w.win _ (mem_of_mem_erase hi)).ge
    unfold recip
    positivity
  have eq := sum_erase_add _ recip hb
  rw [w.total] at eq
  exact (ne_of_gt ((lt_add_iff_pos_left _).mpr pos)) eq

theorem chosen (hn : n ∈ A) (ht : 1 ≤ T) : Represented A T n := by
  refine ⟨{n},singleton_nonempty _,singleton_subset_iff.mpr hn,?_,by simp⟩
  intro b hb
  obtain rfl := mem_singleton.mp hb
  exact ⟨1,1,by decide,le_rfl,ht,rfl⟩

theorem singleton_or_multi (r : Represented A T n) : n ∈ A ∨ Multi A T n := by
  obtain ⟨B,w⟩ := r
  have hc := card_pos.mpr w.nonempty
  by_cases h : 2 ≤ B.card
  · exact Or.inr ⟨B,w,h⟩
  obtain ⟨b,rfl⟩ := card_eq_one.mp (show B.card = 1 by omega)
  have he := w.total
  simp only [sum_singleton, recip, one_div, inv_inj] at he
  have hbn : b = n := Nat.cast_injective (R := ℚ) he
  exact Or.inl (hbn ▸ singleton_subset_iff.mp w.subset)

theorem partition (safe : Safe A) (hn : 0 < n) (ht : 1 ≤ T) :
    H A n + Bad A T n + D A T n = 1 := by
  unfold H Bad D
  by_cases hm : Multi A T n
  · obtain ⟨B,w,_⟩ := show Multi A T n from hm
    rw [if_neg (hm.excludes safe hn), if_pos (show Represented A T n from ⟨B,w⟩), if_pos hm]
  rw [if_neg hm]
  by_cases ha : n ∈ A
  · rw [if_pos ha, if_pos (chosen ha ht)]
  · have hr : ¬ Represented A T n := fun r => (singleton_or_multi r).elim ha hm
    rw [if_neg ha, if_neg hr]

theorem recip_mul (u v : ℕ) : recip (u*v) = recip u * recip v := by
  simp only [recip, Nat.cast_mul, one_div, mul_inv]

/- Works for arbitrary finite, distinct tails sampled above the head. -/
variable {a : ℕ → ℕ}

theorem assemble (hg : 0 < g) (hx : 0 < x) (hs : 2 ≤ S.card)
    (larger : ∀ y ∈ S, x < y*a y) (rough : ∀ y ∈ S, Rough T y)
    (cop : ∀ y ∈ S, ∀ z ∈ S, y.Coprime (a z))
    (cap : ∀ y ∈ S, y*a y*T ≤ U) (eq : (∑ y ∈ S, recip (y*a y)) = recip x)
    (tails : ∀ y ∈ S, Represented A T (g*(y*a y))) :
    ∃ B, Witness A U (g*x) B ∧ S.card ≤ B.card ∧ ∀ b ∈ B, g*x < b := by
  let F : ℕ → Finset ℕ := fun y =>
    if hy : y ∈ S then Classical.choose (tails y hy) else ∅
  have w (y : ℕ) (hy : y ∈ S) : Witness A T (g*(y*a y)) (F y) := by
    dsimp [F]
    rw [dif_pos hy]
    exact Classical.choose_spec (tails y hy)
  have hd : (S : Set ℕ).PairwiseDisjoint F := by
    intro y hy z hz ne
    apply disjoint_left.mpr
    intro b hby hbz
    exact ne (recover hg (rough y hy) (rough z hz) (cop y hy z hz) (cop z hz y hy)
      ((w y hy).win _ hby) ((w z hz).win _ hbz))
  have hc : S.card ≤ (S.biUnion F).card := by
    rw [card_biUnion hd]
    calc
      S.card = ∑ _y ∈ S, (1 : ℕ) := by simp
      _ ≤ ∑ y ∈ S, (F y).card := sum_le_sum fun y hy => card_pos.mpr (w y hy).nonempty
  refine ⟨S.biUnion F, ⟨card_pos.mp (by omega),?_,?_,?_⟩, hc, ?_⟩
  · intro b hb
    obtain ⟨y,hy,hby⟩ := mem_biUnion.mp hb
    exact (w y hy).subset hby
  · intro b hb
    obtain ⟨y,hy,hby⟩ := mem_biUnion.mp hb
    exact ((w y hy).win _ hby).raise hx (larger y hy).le (cap y hy)
  · rw [sum_biUnion hd]
    calc
      _ = ∑ y ∈ S, recip g * recip (y*a y) := sum_congr rfl fun y hy =>
        (w y hy).total.trans (recip_mul _ _)
      _ = recip (g*x) := by rw [← Finset.mul_sum, eq, recip_mul]
  · intro b hb
    obtain ⟨y,hy,hby⟩ := mem_biUnion.mp hb
    exact (Nat.mul_lt_mul_of_pos_left (larger y hy) hg).trans_le ((w y hy).win _ hby).ge

/-- The lower bound for D plus the sum of Bad holds for any finite set A. -/
theorem weightedD (hg : 0 < g) (hx : 0 < x) (hs : 2 ≤ S.card)
    (larger : ∀ y ∈ S, x < y*a y) (rough : ∀ y ∈ S, Rough T y)
    (cop : ∀ y ∈ S, ∀ z ∈ S, y.Coprime (a z))
    (cap : ∀ y ∈ S, y*a y*T ≤ U) (eq : (∑ y ∈ S, recip (y*a y)) = recip x) :
    1 ≤ D A U (g*x) + ∑ y ∈ S, Bad A T (g*(y*a y)) := by
  by_cases h : ∀ y ∈ S, Represented A T (g*(y*a y))
  · obtain ⟨B,w,hc,_⟩ := assemble hg hx hs larger rough cop cap eq h
    have hm : Multi A U (g*x) := ⟨B,w,hs.trans hc⟩
    rw [D, if_pos hm]
    omega
  · have ex : ∃ y ∈ S, ¬ Represented A T (g*(y*a y)) := by
      by_contra h'
      exact h fun y hy => Classical.byContradiction fun hn => h' ⟨y,hy,hn⟩
    obtain ⟨y,hy,hn⟩ := ex
    have le : Bad A T (g*(y*a y)) ≤ ∑ z ∈ S, Bad A T (g*(z*a z)) :=
      single_le_sum (f := fun z => Bad A T (g*(z*a z))) (fun _ _ => Nat.zero_le _) hy
    have one : Bad A T (g*(y*a y)) = 1 := if_neg hn
    omega

/-- Pointwise inequality for tails with local multipliers. -/
theorem pointwiseWeighted (safe : Safe A) (hg : 0 < g) (hx : 0 < x)
    (hu : 1 ≤ U) (hs : 2 ≤ S.card)
    (larger : ∀ y ∈ S, x < y*a y) (rough : ∀ y ∈ S, Rough T y)
    (cop : ∀ y ∈ S, ∀ z ∈ S, y.Coprime (a z))
    (cap : ∀ y ∈ S, y*a y*T ≤ U) (eq : (∑ y ∈ S, recip (y*a y)) = recip x) :
    H A (g*x) + Bad A U (g*x) ≤ ∑ y ∈ S, Bad A T (g*(y*a y)) := by
  have hp := partition safe (Nat.mul_pos hg hx) hu
  have hw := weightedD (A := A) hg hx hs larger rough cop cap eq
  omega

/-- Specialization to at least two distinct tails, each with local multiplier one. -/
theorem pointwise (safe : Safe A) (hg : 0 < g) (hx : 0 < x)
    (hu : 1 ≤ U) (hs : 2 ≤ S.card)
    (larger : ∀ y ∈ S, x < y) (rough : ∀ y ∈ S, Rough T y)
    (cap : ∀ y ∈ S, y*T ≤ U) (eq : (∑ y ∈ S, recip y) = recip x) :
    H A (g*x) + Bad A U (g*x) ≤ ∑ y ∈ S, Bad A T (g*y) := by
  simpa only [Nat.mul_one] using
    pointwiseWeighted (a := fun _ => 1) safe hg hx hu hs
      (by simpa only [Nat.mul_one] using larger) rough
      (fun _ _ _ _ => Nat.coprime_one_right _)
      (by simpa only [Nat.mul_one] using cap) (by simpa only [Nat.mul_one] using eq)

theorem Witness.enlarge (w : Witness A T n B) (h : T ≤ U) : Witness A U n B := by
  refine ⟨w.nonempty,w.subset,?_,w.total⟩
  intro b hb
  obtain ⟨r,c,hc,hcr,hrt,he⟩ := w.win b hb
  exact ⟨r,c,hc,hcr,hrt.trans h,he⟩

theorem monotone_status (A : Finset ℕ) (n : ℕ) (h : T ≤ U) :
    Bad A U n ≤ Bad A T n ∧ D A T n ≤ D A U n := by
  constructor
  · unfold Bad
    by_cases hr : Represented A T n
    · obtain ⟨B,w⟩ := hr
      rw [if_pos (show Represented A U n from ⟨B,w.enlarge h⟩)]
      exact Nat.zero_le _
    · rw [if_neg hr]
      split <;> decide
  · unfold D
    by_cases hm : Multi A T n
    · obtain ⟨B,w,hb⟩ := show Multi A T n from hm
      rw [if_pos hm,if_pos (show Multi A U n from ⟨B,w.enlarge h,hb⟩)]
    · rw [if_neg hm]
      exact Nat.zero_le _

end Erdos301

#print axioms Erdos301.Window.ge
#print axioms Erdos301.Window.raise
#print axioms Erdos301.Rough.coprime
#print axioms Erdos301.coprime_small_primes
#print axioms Erdos301.rough_mono
#print axioms Erdos301.support_cap
#print axioms Erdos301.recover
#print axioms Erdos301.Multi.excludes
#print axioms Erdos301.chosen
#print axioms Erdos301.singleton_or_multi
#print axioms Erdos301.partition
#print axioms Erdos301.recip_mul
#print axioms Erdos301.assemble
#print axioms Erdos301.weightedD
#print axioms Erdos301.pointwiseWeighted
#print axioms Erdos301.pointwise
#print axioms Erdos301.Witness.enlarge
#print axioms Erdos301.monotone_status
