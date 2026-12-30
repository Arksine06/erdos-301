import IntegerTransfer
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.Order.LiminfLimsup
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith

/-!
The only arithmetic/existence input on the lower side is Approx.
This theorem quantifies over all sufficiently large N, with one common
residue test and a fixed cost per approximation. No asymptotic is assumed
of the maximum in that input.
-/
namespace Erdos301Audit
open Filter Finset
open scoped Topology

def MaxSpec (f : ℕ → ℕ) : Prop :=
  ∀ N, IsGreatest {k | ∃ A ⊆ Icc 1 N, NonemptyFree A ∧ A.card = k} (f N)

def Approx (C : ℝ) : Prop :=
  ∀ c : ℝ, c < C →
    ∃ (K M : ℕ) (F : ZMod M → ℚ → Prop) (Q D E : ℝ) (V : ℕ),
      0 < M ∧ LongTest K M F ∧ c < Q - D ∧
      ∀ N : ℕ, V ≤ N →
        ∃ (I : Finset ℕ) (A : ℕ → Finset ℕ) (col : ℕ → ℕ) (U : Finset ℕ),
          (∀ i ∈ I, ∀ n ∈ A i, col n = i ∧ Readable N K M F n) ∧
          (∀ i ∈ I, TwoFree (A i)) ∧ Covered N K col U ∧
          (U.card : ℝ) ≤ D * N ∧ Q * N ≤ (↑(∑ i ∈ I, (A i).card) : ℝ) + E

theorem lower_every_scale {C : ℝ} {f : ℕ → ℕ}
    (hf : MaxSpec f) (h : Approx C) (c : ℝ) (hc : c < C) :
    ∀ᶠ N : ℕ in atTop, c < (f N : ℝ) / N := by
  obtain ⟨K,M,F,Q,D,E,V,_,ht,gap,hN⟩ := h c hc
  obtain ⟨k,hk⟩ := exists_nat_gt (E / (Q-D-c))
  filter_upwards [eventually_ge_atTop V, eventually_ge_atTop k,
    eventually_ge_atTop (1 : ℕ)] with N hV hkn hpos
  have hpos' : (0 : ℝ) < N := by exact_mod_cast (show 0 < N by omega)
  obtain ⟨I,A,col,U,hA,h₂,hU,hu,hq⟩ := hN N hV
  obtain ⟨W, hw, hw', hwc⟩ := assemble ht I A col U hA h₂ hU
  have hsize : W.card ≤ f N := (hf N).2 ⟨W,hw,hw',rfl⟩
  have hw'c : (↑(∑ i ∈ I, (A i).card) : ℝ) ≤ (f N : ℝ) + U.card := by
    exact_mod_cast hwc.trans (Nat.add_le_add_right hsize U.card)
  have hcost : E < (N : ℝ) * (Q-D-c) :=
    (div_lt_iff₀ (by linarith : 0 < Q-D-c)).mp (hk.trans_le (by exact_mod_cast hkn))
  apply (lt_div_iff₀ hpos').mpr
  linarith

theorem ordinary_limit {C : ℝ} {f : ℕ → ℕ} (hf : MaxSpec f) (h : Approx C)
    (hu : limsup (fun n : ℕ => (f n : ℝ) / n) atTop = C) :
    Tendsto (fun n : ℕ => (f n : ℝ) / n) atTop (𝓝 C) := by
  apply tendsto_order.2
  refine ⟨lower_every_scale hf h, ?_⟩
  intro b hb
  refine eventually_lt_of_limsup_lt (hu.trans_lt hb) ?_
  refine ⟨(1 : ℝ), eventually_map.mpr ?_⟩
  filter_upwards [eventually_ge_atTop (1 : ℕ)] with n hn
  obtain ⟨A,hA,_,he⟩ := (hf n).1
  have hsize : f n ≤ n := by
    rw [← he]
    simpa using card_le_card hA
  have hn' : (0 : ℝ) < n := by exact_mod_cast (show 0 < n by omega)
  change (f n : ℝ) / n ≤ 1
  exact (div_le_one hn').mpr (by exact_mod_cast hsize)

#print axioms ordinary_limit
end Erdos301Audit
