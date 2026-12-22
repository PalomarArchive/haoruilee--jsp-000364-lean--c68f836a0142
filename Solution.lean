module

public import Mathlib.Data.Finset.Prod
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Set.Card
public import Mathlib.NumberTheory.Divisors
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Order.LiminfLimsup
public import Mathlib.Topology.Instances.Real.Lemmas
public import verification.SemanticBridge

/-!
# Proved Solution for JSP-000364 (Erdős Problem #449)

Delegates directly to the verified pure-Mathlib semantic bridge in `verification/SemanticBridge.lean`.
-/

@[expose] public section

open Filter Finset Set
open scoped Topology

namespace JSP000364Palomar

/-- Textbook classical count of ordered divisor pairs `(d₁, d₂)` of `n` satisfying
`1 ≤ d₁ ≤ n`, `1 ≤ d₂ ≤ n`, `d₁ ∣ n`, `d₂ ∣ n`, and `d₁ < d₂ < 2 * d₁`. -/
def classicalCloseDivisorCount (n : ℕ) : ℕ :=
  (((Finset.Icc 1 n) ×ˢ (Finset.Icc 1 n)).filter
    fun p => p.1 ∣ n ∧ p.2 ∣ n ∧ p.1 < p.2 ∧ p.2 < 2 * p.1).card

theorem fc_erdos_449_defeq :
    ¬ (∀ ε : ℝ, 0 < ε →
        Tendsto (fun b : ℕ ↦
          ((({n : ℕ | (classicalCloseDivisorCount n : ℝ) < ε * (n.divisors.card : ℝ)} ∩
              Set.univ) ∩ Set.Iio b).ncard : ℝ) /
            ((Set.univ ∩ Set.Iio b).ncard : ℝ))
          atTop (𝓝 1)) := by
  have heq : classicalCloseDivisorCount = Erdos449.r := by
    funext n
    exact JSP000364Audit.classicalCloseDivisorCount_eq n
  rw [heq]
  exact JSP000364Audit.fc_erdos_449_defeq

theorem fc_positive_density_defeq (K : ℝ) :
    0 < atTop.liminf (fun b : ℕ ↦
      ((({n : ℕ | K * (n.divisors.card : ℝ) < (classicalCloseDivisorCount n : ℝ)} ∩
          Set.univ) ∩ Set.Iio b).ncard : ℝ) /
        ((Set.univ ∩ Set.Iio b).ncard : ℝ)) := by
  have heq : classicalCloseDivisorCount = Erdos449.r := by
    funext n
    exact JSP000364Audit.classicalCloseDivisorCount_eq n
  rw [heq]
  exact JSP000364Audit.fc_positive_density_defeq K

open scoped Classical in
theorem classical_positive_proportion_Icc (K : ℝ) :
    ∃ δ : ℝ, 0 < δ ∧ ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      δ * (N : ℝ) ≤ (((Finset.Icc 1 N).filter fun n =>
        K * (n.divisors.card : ℝ) < (classicalCloseDivisorCount n : ℝ)).card : ℝ) :=
  JSP000364Audit.classical_positive_proportion_Icc K

open scoped Classical in
theorem classical_erdos_449_Icc :
    ¬ (∀ ε : ℝ, 0 < ε →
        Filter.Tendsto (fun N : ℕ =>
          (((Finset.Icc 1 N).filter fun n =>
            (classicalCloseDivisorCount n : ℝ) < ε * (n.divisors.card : ℝ)).card : ℝ) / (N : ℝ))
          Filter.atTop (nhds 1)) :=
  JSP000364Audit.classical_erdos_449_Icc

end JSP000364Palomar
