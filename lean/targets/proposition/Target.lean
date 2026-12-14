import Mathlib

/-- The series for the ordinary Lüroth expansion, with the digits indexed from zero. -/
private def isLurothExpansion (digits : ℕ → ℕ) (x : ℝ) : Prop :=
  (∀ n, 2 ≤ digits n) ∧
    HasSum (fun n : ℕ =>
      ((digits n : ℝ) * (Finset.range n).prod (fun j =>
        (digits j : ℝ) * ((digits j : ℝ) - 1)))⁻¹) x

private def lurothDigitsAtMost (k : ℕ) : Set ℝ :=
  {x | ∃ digits : ℕ → ℕ, isLurothExpansion digits x ∧ ∀ n, digits n ≤ k}

private def lurothDigitsAtLeast (k : ℕ) : Set ℝ :=
  {x | ∃ digits : ℕ → ℕ, isLurothExpansion digits x ∧ ∀ n, k ≤ digits n}

/-- Gravgaard and Lee, arXiv:2506.12513v2, §2.1, Conjecture 2.6. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 2 ≤ k → ∀ r : ℝ,
    ∃ x ∈ lurothDigitsAtMost k, ∃ y ∈ lurothDigitsAtLeast k,
      ∃ m : ℤ, r = x + y + (m : ℝ)
