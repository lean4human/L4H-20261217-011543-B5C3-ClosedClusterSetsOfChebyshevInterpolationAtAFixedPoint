import Mathlib

/-- The first-kind Chebyshev roots in row n + 1, indexed from zero. -/
noncomputable def erdos1151Node (n : ℕ) (k : Fin (n + 1)) : ℝ :=
  Real.cos (((2 * (k.val : ℝ) + 1) * Real.pi) / (2 * ((n + 1 : ℕ) : ℝ)))

/-- The value at x of the interpolant in row n + 1. -/
noncomputable def erdos1151InterpolantValue (f : ℝ → ℝ) (x : ℝ) (n : ℕ) : ℝ :=
  (Lagrange.interpolate Finset.univ (erdos1151Node n)
    (fun k => f (erdos1151Node n k))).eval x

/-- Realization of closed cluster sets in the extended real line at a fixed point. -/
def wishpool_target_prop : Prop :=
  ∀ p q : ℕ, Odd p → Odd q →
    ∀ A : Set EReal, IsClosed A → A.Nonempty →
      ∃ f : ℝ → ℝ, ContinuousOn f (Set.Icc (-1 : ℝ) 1) ∧
        ∀ a : EReal,
          a ∈ A ↔ MapClusterPt a Filter.atTop (fun n =>
            (erdos1151InterpolantValue f (Real.cos (Real.pi * (p : ℝ) / (q : ℝ))) n : EReal))
