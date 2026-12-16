import Mathlib

def wishpool_target_prop : Prop :=
  let minimum : ℕ → ℕ := fun k =>
    sInf {n : ℕ | 2 * k ≤ n ∧
      ∃ j < k, ¬ (n - j) ∣ n.choose k ∧
        ∀ i < k, i ≠ j → (n - i) ∣ n.choose k}
  let rate : ℕ → ℝ := fun k => Real.log (minimum k : ℝ) / (k : ℝ)
  ∃ a b : ℝ, 0 < a ∧ a < b ∧
    Filter.Eventually (fun k : ℕ => a ≤ rate k ∧ rate k ≤ b) Filter.atTop ∧
      ∀ limit : ℝ, ¬ Filter.Tendsto rate Filter.atTop (nhds limit)
