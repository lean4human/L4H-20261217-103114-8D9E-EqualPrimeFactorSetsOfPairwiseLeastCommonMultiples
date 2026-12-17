import Mathlib

/-- Pomerance's question on pairwise lcm prime factors in a dense set of positive integers. -/
def wishpool_target_prop : Prop :=
  ∀ (c : ℝ), 0 < c →
    ∃ n₀ : ℕ, ∀ (n : ℕ), n₀ < n →
      ∀ (A : Finset ℕ), A ⊆ Finset.Icc 1 n →
        c * (n : ℝ) < (A.card : ℝ) →
          ∃ x y z : ℕ,
            x ∈ A ∧ y ∈ A ∧ z ∈ A ∧
            x ≠ y ∧ x ≠ z ∧ y ≠ z ∧
            Nat.primeFactors (Nat.lcm x y) = Nat.primeFactors (Nat.lcm x z) ∧
            Nat.primeFactors (Nat.lcm x z) = Nat.primeFactors (Nat.lcm y z)
