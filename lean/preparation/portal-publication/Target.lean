import Mathlib.Analysis.InnerProductSpace.PiL2

open scoped InnerProductSpace

/-- Ding–Hu Definition 1, expressed as a full level set of unit vectors. -/
def DingHuHyperdiskCover.IsHyperdisk {n : ℕ} (s : Set (EuclideanSpace ℂ (Fin n))) : Prop :=
  ∃ (m : ℕ) (φ : Fin m → EuclideanSpace ℂ (Fin n)) (r : Fin m → ℝ),
    Orthonormal ℂ φ ∧ Submodule.span ℂ (Set.range φ) = Submodule.span ℂ s ∧
      (∀ j, 0 < r j) ∧ s = {ψ | ‖ψ‖ = 1 ∧ ∀ j, ‖⟪φ j, ψ⟫_ℂ‖ = r j}

/-- Ding–Hu Definition 4. -/
def DingHuHyperdiskCover.IsRegularSubset {n : ℕ}
    (c s : Set (EuclideanSpace ℂ (Fin n))) : Prop :=
  DingHuHyperdiskCover.IsHyperdisk s ∧ ((Submodule.span ℂ c : Set _) ∩ s = c)

/-- Ding–Hu §V, second open question, with the contained covers of Eq. (16). -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (s c : Set (EuclideanSpace ℂ (Fin n))),
    DingHuHyperdiskCover.IsRegularSubset c s →
      ∃ (k : ℕ) (h : Fin k → Set (EuclideanSpace ℂ (Fin n))),
        (∀ i, DingHuHyperdiskCover.IsHyperdisk (h i) ∧ h i ⊆ c) ∧ c = ⋃ i, h i
