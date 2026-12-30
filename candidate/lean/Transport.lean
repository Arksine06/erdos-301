import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Module.Equiv.Basic
import Mathlib.Tactic.Abel
import Mathlib.Algebra.Field.Rat
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
The parameter β is a^δ. Both δ cases are proved at once, even in
different codomain fibers.  See §§11.1 and 14.3 of the manuscript.
-/
namespace Erdos301Audit
open Finset

variable {V E : Type} [AddCommGroup V] [Module ℚ V]
  [AddCommGroup E] [Module ℚ E]

theorem untransport {Y : Type} [AddCommGroup Y] [Module ℚ Y]
    (L : E ≃ₗ[ℚ] Y) (j : V →ₗ[ℚ] E) (k : V →ₗ[ℚ] Y)
    (v : E) (u : Y) (r w : V) {a β : ℚ}
    (ha : a ≠ 0) (hb : β ≠ 0)
    (hv : L v = β • (u + k r)) (hj : ∀ z, L (j z) = k (a • z)) :
    L.symm (u + k w) = β⁻¹ • v + j (a⁻¹ • (w - r)) := by
  apply L.injective
  rw [L.apply_symm_apply, map_add, map_smul, hv, inv_smul_smul₀ hb,
      hj, smul_inv_smul₀ ha, map_sub]
  abel

variable {ι : Type} [Fintype ι]

theorem untransport_sum {Y : ι → Type} [∀ i, AddCommGroup (Y i)] [∀ i, Module ℚ (Y i)]
    (L : ∀ i, E ≃ₗ[ℚ] Y i) (j : V →ₗ[ℚ] E) (k : ∀ i, V →ₗ[ℚ] Y i)
    (v : ι → E) (u : ∀ i, Y i) (r w : ι → V) {a β : ι → ℚ}
    (ha : ∀ i, a i ≠ 0) (hb : ∀ i, β i ≠ 0) (inj : Function.Injective j)
    (hv : ∀ i, L i (v i) = β i • (u i + k i (r i)))
    (hj : ∀ i z, L i (j z) = k i (a i • z))
    (rep : ∑ i, (β i)⁻¹ • v i = 0)
    (hit : ∑ i, (L i).symm (u i + k i (w i)) = 0) :
    ∑ i, (a i)⁻¹ • w i = ∑ i, (a i)⁻¹ • r i := by
  have h i := untransport (L i) j (k i) (v i) (u i) (r i) (w i)
    (ha i) (hb i) (hv i) (hj i)
  simp_rw [h, smul_sub, map_sub] at hit
  rw [sum_add_distrib, rep, zero_add, sum_sub_distrib, sub_eq_zero,
      ← map_sum, ← map_sum] at hit
  exact inj hit

theorem forced_row_cancel (v₀ : E) (c a : ι → ℚ)
    (row : ∑ i, c i / a i = 0) :
    ∑ i, (a i)⁻¹ • (c i • v₀) = 0 := by
  simp_rw [smul_smul, inv_mul_eq_div]
  rw [← sum_smul, row, zero_smul]

theorem recombine (c a r : ι → ℚ) {scale : ℚ} (hl : scale ≠ 0)
    (inner : ∑ i, (scale * (c i / a i)) / r i = 0) :
    ∑ i, c i / (a i * r i) = 0 := by
  refine (mul_eq_zero.mp (show scale * (∑ i, c i / (a i * r i)) = 0 from ?_)).resolve_left hl
  rw [mul_sum, ← inner]
  exact sum_congr rfl fun i _ => by simp only [div_eq_mul_inv, mul_inv_rev]; ac_rfl

theorem old_inverse_fails :
    (1 : ℚ) + 2 * (0 - 1) ≠ 0 ∧ (1 : ℚ) + 2 * ((0-1)/2) = 0 := by
  norm_num

#print axioms untransport_sum
#print axioms forced_row_cancel
#print axioms recombine
#print axioms old_inverse_fails
end Erdos301Audit
