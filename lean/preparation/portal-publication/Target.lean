import Mathlib

/-- The convergent series in Garrappa, Gerhold, Popolizio and Simon, equation (1.1).
The reciprocal Gamma coefficient is zero at a pole. -/
def GGPS2025MittagLeffler.IsSourceSeries (E : ℝ → ℝ → ℂ → ℂ) : Prop :=
  ∀ α : ℝ, 0 < α → ∀ β : ℝ, ∀ z : ℂ,
    HasSum (fun k : ℕ => z ^ k / (Real.Gamma (α * (k : ℝ) + β) : ℂ))
      (E α β z)

noncomputable def GGPS2025MittagLeffler.reciprocal (E : ℝ → ℝ → ℂ → ℂ)
    (α β x : ℝ) : ℝ :=
  1 / (E α β (x : ℂ)).re

def GGPS2025MittagLeffler.CompletelyMonotoneOn (h : ℝ → ℝ) : Prop :=
  ContDiffOn ℝ ⊤ h (Set.Ioi 0) ∧
    ∀ k : ℕ, ∀ t : ℝ, 0 < t → 0 ≤ (-1) ^ k * iteratedDeriv k h t

/-- Conjecture 25 of arXiv:2410.11852v4, p. 18.
The global inequality and complete monotonicity are each equivalent to membership
in the specified closed interval. -/
def wishpool_target_prop : Prop :=
  (∃ E : ℝ → ℝ → ℂ → ℂ, GGPS2025MittagLeffler.IsSourceSeries E) ∧
    ∀ E : ℝ → ℝ → ℂ → ℂ, GGPS2025MittagLeffler.IsSourceSeries E →
      ∀ α : ℝ, ∀ β : ℝ, 1 < α → α < 2 → 0 ≤ β →
        (((∀ z : ℂ, (E α β (z.re : ℂ)).re ≤ ‖E α β z‖) ↔
            (α - 1 ≤ β ∧ β ≤ α)) ∧
          ((α - 1 ≤ β ∧ β ≤ α) ↔
            ((∀ x : ℝ, 0 < x → 0 < GGPS2025MittagLeffler.reciprocal E α β x) ∧
              GGPS2025MittagLeffler.CompletelyMonotoneOn
                (GGPS2025MittagLeffler.reciprocal E α β))))
