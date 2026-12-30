import IntegerTransfer

/-!
Appendix B. Products with all units still present avoid inversion and
division in ZMod. A local obstruction implies failure of the global Poly.
-/
namespace Erdos301Audit
open Finset

def NormDiff (B : Finset ℕ) (p h m : ℕ) (e : ℕ → ℕ) (a : ℤ) (v : ℕ → ℤ) : ℤ :=
  (p : ℤ)^(m-h) * (∏ j ∈ B, v j) -
    ∑ b ∈ B, (p : ℤ)^(m-e b) * a * ∏ j ∈ B.erase b, v j

theorem local_factor {B : Finset ℕ} {p h m : ℕ} {e : ℕ → ℕ} {a : ℤ} {v : ℕ → ℤ}
    (hh : h ≤ m) (he : ∀ b ∈ B, e b ≤ m) (hm : m ≤ h + ∑ b ∈ B, e b) :
    (∏ j ∈ B, (p : ℤ)^(e j) * v j) -
      (p : ℤ)^h * a * (∑ b ∈ B, ∏ j ∈ B.erase b, (p : ℤ)^(e j) * v j) =
      (p : ℤ)^(h + (∑ b ∈ B, e b) - m) * NormDiff B p h m e a v := by
  unfold NormDiff
  rw [mul_sub, mul_sum, mul_sum]
  congr 1
  · rw [prod_mul_distrib, Finset.prod_pow_eq_pow_sum, ← mul_assoc, ← pow_add]
    have heq : h + (∑ b ∈ B, e b) - m + (m-h) = ∑ b ∈ B, e b := by omega
    rw [heq]
  · refine sum_congr rfl ?_
    intro b hb
    have hs := Finset.sum_erase_add _ e hb
    have hle := he b hb
    have heq : h + (∑ j ∈ B, e j) - m + (m-e b) = h + ∑ j ∈ B.erase b, e j := by
      omega
    rw [prod_mul_distrib, Finset.prod_pow_eq_pow_sum]
    calc
      _ = (p : ℤ)^h * (p : ℤ)^(∑ j ∈ B.erase b, e j) * a * ∏ j ∈ B.erase b, v j := by ring
      _ = _ := by rw [← pow_add, ← heq, pow_add]; ring

theorem local_congruence {M p r h m : ℕ} {B : Finset ℕ}
    {e : ℕ → ℕ} {a : ℤ} {v : ℕ → ℤ}
    (hp : 0 < p) (hh : h ≤ m) (he : ∀ b ∈ B, e b ≤ m)
    (hm : m ≤ h + ∑ b ∈ B, e b)
    (hd : p^(h + (∑ b ∈ B, e b) - m + r) ∣ M)
    (ht : Poly ((p : ZMod M)^h * a) B (fun j => (p : ZMod M)^(e j) * v j)) :
    (p : ℤ)^r ∣ NormDiff B p h m e a v := by
  let d := h + (∑ b ∈ B, e b) - m
  have aux : (M : ℤ) ∣ (p : ℤ)^d * NormDiff B p h m e a v := by
    unfold d
    rw [← local_factor hh he hm, ← ZMod.intCast_zmod_eq_zero_iff_dvd]
    unfold Poly at ht
    simpa only [Int.cast_sub, Int.cast_sum, Int.cast_prod, Int.cast_mul, Int.cast_pow,
      Int.cast_natCast, sub_eq_zero] using ht
  have hdiv : (p : ℤ)^(d+r) ∣ (M : ℤ) := by exact_mod_cast hd
  rw [pow_add] at hdiv
  have hne : (p : ℤ)^d ≠ 0 := by positivity
  exact (mul_dvd_mul_iff_left hne).mp (hdiv.trans aux)


/-- The certificate supplies a violating local test on each admissible tuple.
    Only the products of units, never their inverses, occur here. -/
def LocalExclusion (K M : ℕ) (F : ZMod M → ℚ → Prop) : Prop :=
  ∀ (B : Finset ℕ), 3 ≤ B.card → B.card < K →
    ∀ (u : ZMod M) (w : ℕ → ZMod M) (x : ℚ) (y : ℕ → ℚ),
      F u x → (∀ b ∈ B, F (w b) (y b)) →
        x = ∑ b ∈ B, y b →
        ∃ (p r h m l : ℕ) (e : ℕ → ℕ) (a : ℤ) (v : ℕ → ℤ),
          0 < p ∧ h ≤ m ∧ (∀ b ∈ B, e b ≤ m) ∧ m ≤ h + ∑ b ∈ B, e b ∧
          m ≤ l ∧ p^(K*l+r) ∣ M ∧ u = (p : ZMod M)^h * a ∧
          (∀ b ∈ B, w b = (p : ZMod M)^(e b) * v b) ∧
          ¬ (p : ℤ)^r ∣ NormDiff B p h m e a v

theorem local_to_long {K M : ℕ} {F : ZMod M → ℚ → Prop} (hc : LocalExclusion K M F) :
    LongTest K M F := by
  intro B h3 hk u w x y hx hy hs ht
  obtain ⟨p,r,h,m,l,e,a,v,hp,hh,he,hm,hl,hd,hu,hw,hn⟩ := hc B h3 hk u w x y hx hy hs
  have hs' : ∑ b ∈ B, e b ≤ K*l := by
    calc
      _ ≤ ∑ _b ∈ B, l := sum_le_sum (fun b hb => (he b hb).trans hl)
      _ = B.card * l := by simp
      _ ≤ _ := Nat.mul_le_mul_right l hk.le
  apply hn
  apply local_congruence (M := M) hp hh he hm
  · exact dvd_trans (pow_dvd_pow p (by omega : h + (∑ b ∈ B, e b) - m + r ≤ K*l+r)) hd
  · rw [hu] at ht
    unfold Poly at *
    rw [prod_congr rfl hw] at ht
    refine ht.trans ?_
    congr 1
    refine sum_congr rfl ?_
    intro b _
    exact prod_congr rfl fun j hj => hw j (mem_of_mem_erase hj)

#print axioms local_congruence
#print axioms local_to_long
end Erdos301Audit
