import Mathlib

-- Lean index n represents source index n + 1.
def wishpool_target_prop : Prop :=
  ∃ (a : ℕ → ℕ) (r s : ℚ),
    StrictMono a ∧
    2 ≤ a 0 ∧
    HasSum (fun n : ℕ => (1 : ℝ) / (a n : ℝ)) (r : ℝ) ∧
    HasSum (fun n : ℕ => (1 : ℝ) / ((a n : ℝ) - 1)) (s : ℝ) ∧
    Filter.Tendsto (fun n : ℕ => Real.rpow (a n : ℝ) (1 / ((n : ℝ) + 1)))
      Filter.atTop Filter.atTop
