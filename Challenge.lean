module

public import Mathlib.Data.Finset.Prod
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Set.Card
public import Mathlib.NumberTheory.Divisors
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Order.LiminfLimsup
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Advertised Statements for JSP-000364 (Erdős Problem #449)

Pure-Mathlib statement surface for Palomar / Comparator verification:
1. `JSP000364Palomar.fc_erdos_449_defeq` — negative resolution matching
   `FormalConjectures/ErdosProblems/449.lean` (with unfolded `Set.ncard` natural density).
2. `JSP000364Palomar.fc_positive_density_defeq` — positive lower density of `{n | K τ(n) < r(n)}`
   for every `K ∈ ℝ`.
3. `JSP000364Palomar.classical_positive_proportion_Icc` — explicit `Finset.Icc 1 N` positive
   proportion strengthening.
4. `JSP000364Palomar.classical_erdos_449_Icc` — `Finset.Icc 1 N` natural-density disproof.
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
  sorry

theorem fc_positive_density_defeq (K : ℝ) :
    0 < atTop.liminf (fun b : ℕ ↦
      ((({n : ℕ | K * (n.divisors.card : ℝ) < (classicalCloseDivisorCount n : ℝ)} ∩
          Set.univ) ∩ Set.Iio b).ncard : ℝ) /
        ((Set.univ ∩ Set.Iio b).ncard : ℝ)) := by
  sorry

open scoped Classical in
theorem classical_positive_proportion_Icc (K : ℝ) :
    ∃ δ : ℝ, 0 < δ ∧ ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      δ * (N : ℝ) ≤ (((Finset.Icc 1 N).filter fun n =>
        K * (n.divisors.card : ℝ) < (classicalCloseDivisorCount n : ℝ)).card : ℝ) := by
  sorry

open scoped Classical in
theorem classical_erdos_449_Icc :
    ¬ (∀ ε : ℝ, 0 < ε →
        Filter.Tendsto (fun N : ℕ =>
          (((Finset.Icc 1 N).filter fun n =>
            (classicalCloseDivisorCount n : ℝ) < ε * (n.divisors.card : ℝ)).card : ℝ) / (N : ℝ))
          Filter.atTop (nhds 1)) := by
  sorry

end JSP000364Palomar
