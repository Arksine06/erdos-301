import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-!
§11.3.  Proof of the two-limit truncation, including simultaneous
selection for a finite list of tests with a single outer index.
The inner filter and its index type may vary with the outer index.
-/
namespace Erdos301Audit
open Filter Finset
open scoped Topology
variable {α : Type} {β : α → Type}

/-- The product bound is used on the *unconditioned* two marginals.
No independence conditional on success is required. -/
structure TwoStage (f : Filter α) (g : ∀ i, Filter (β i)) (m : ∀ i, β i → ℝ) where
  inner : α → ℝ
  tail : ℕ → α → ℝ
  budget : ℕ → ℝ
  pair : ℕ → ℕ → α → ℝ
  nonneg : ∀ i j, 0 ≤ m i j
  inner_limit : ∀ i, Tendsto (m i) (g i) (𝓝 (inner i))
  majorize : ∀ i n, inner i ≤ tail n i + ∑ r ∈ range n, ∑ s ∈ range n, pair r s i
  pair_test : ∀ r s, Tendsto (pair r s) f (𝓝 0)
  tail_limit : ∀ n, Tendsto (tail n) f (𝓝 (budget n))
  summable_tail : Tendsto budget atTop (𝓝 0)

variable {f : Filter α} {g : ∀ i, Filter (β i)} {m : ∀ i, β i → ℝ}

theorem two_stage (d : TwoStage f g m) [∀ i, (g i).NeBot] :
    Tendsto d.inner f (𝓝 0) := by
  apply tendsto_order.2
  constructor
  · intro x hx
    exact Eventually.of_forall fun i => hx.trans_le
      (ge_of_tendsto (d.inner_limit i) (Eventually.of_forall (d.nonneg i)))
  · intro y hy
    obtain ⟨n,hn⟩ := (d.summable_tail.eventually (gt_mem_nhds hy)).exists
    have h : Tendsto (fun i => ∑ r ∈ range n, ∑ s ∈ range n, d.pair r s i)
        f (𝓝 0) := by
      simpa only [sum_const_zero] using
        tendsto_finsetSum (range n) (fun r _ =>
          tendsto_finsetSum (range n) (fun s _ => d.pair_test r s))
    have h' := (d.tail_limit n).add h
    rw [add_zero] at h'
    exact (h'.eventually (gt_mem_nhds hn)).mono (fun i hi => (d.majorize i n).trans_lt hi)

theorem simultaneous {κ : Type} (S : Finset κ) (m : κ → ∀ i, β i → ℝ)
    (data : ∀ k, TwoStage f g (m k)) [∀ i, (g i).NeBot] (ε : ℝ) (hp : 0 < ε) :
    ∀ᶠ i in f, ∀ᶠ j in g i, ∀ k ∈ S, m k i j < ε := by
  have out : ∀ᶠ i in f, ∀ k ∈ S, (data k).inner i < ε :=
    (eventually_all_finset S).mpr fun k _ =>
      (two_stage (data k)).eventually (gt_mem_nhds hp)
  exact out.mono fun i hi => (eventually_all_finset S).mpr fun k hk =>
    ((data k).inner_limit i).eventually (gt_mem_nhds (hi k hk))

#print axioms simultaneous
end Erdos301Audit
