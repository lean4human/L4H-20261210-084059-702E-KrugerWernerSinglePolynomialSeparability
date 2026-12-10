import Mathlib

open Matrix
open scoped BigOperators ComplexOrder Kronecker

def SeparabilityPolynomialTarget.coords {m n : ℕ}
    (ρ : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ) :
    (Fin m × Fin n) × (Fin m × Fin n) × Bool → ℝ :=
  fun (p, q, b) => if b then (ρ p q).im else (ρ p q).re

def SeparabilityPolynomialTarget.IsDensity {m n : ℕ}
    (ρ : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ) : Prop :=
  ρ.PosSemidef ∧ trace ρ = 1

def SeparabilityPolynomialTarget.separableCone {m n : ℕ}
    (ρ : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ) : Prop :=
  ∃ k : ℕ,
    ∃ A : Fin k → Matrix (Fin m) (Fin m) ℂ,
      ∃ B : Fin k → Matrix (Fin n) (Fin n) ℂ,
        (∀ i, (A i).PosSemidef ∧ (B i).PosSemidef) ∧
          ρ = ∑ i : Fin k, A i ⊗ₖ B i

def SeparabilityPolynomialTarget.IsInvariant {m n : ℕ}
    (f : MvPolynomial ((Fin m × Fin n) × (Fin m × Fin n) × Bool) ℝ) : Prop :=
  ∀ (UA : unitaryGroup (Fin m) ℂ) (UB : unitaryGroup (Fin n) ℂ)
    (ρ : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ),
    SeparabilityPolynomialTarget.IsDensity ρ →
    MvPolynomial.eval (SeparabilityPolynomialTarget.coords
      (((UA : Matrix _ _ ℂ) ⊗ₖ (UB : Matrix _ _ ℂ)) * ρ *
        ((UA : Matrix _ _ ℂ) ⊗ₖ (UB : Matrix _ _ ℂ))ᴴ)) f =
      MvPolynomial.eval (SeparabilityPolynomialTarget.coords ρ) f

def wishpool_target_prop : Prop :=
  ∀ m n : ℕ, 2 ≤ m → 2 ≤ n →
    ∃ f : MvPolynomial ((Fin m × Fin n) × (Fin m × Fin n) × Bool) ℝ,
      SeparabilityPolynomialTarget.IsInvariant f ∧
        ∀ ρ : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ,
          SeparabilityPolynomialTarget.IsDensity ρ →
            (0 ≤ MvPolynomial.eval (SeparabilityPolynomialTarget.coords ρ) f ↔
              SeparabilityPolynomialTarget.separableCone ρ)
