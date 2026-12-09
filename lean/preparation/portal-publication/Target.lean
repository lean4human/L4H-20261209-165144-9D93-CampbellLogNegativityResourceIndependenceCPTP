import Mathlib

open Matrix
open scoped BigOperators ComplexOrder Kronecker MatrixOrder

/-- A complex positive semidefinite matrix of trace one. -/
def CampbellLogNegativity.IsDensity {I : Type*} [Fintype I]
    (ρ : Matrix I I ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

/-- A finite convex mixture of product density matrices across the two parties. -/
def CampbellLogNegativity.IsSeparable {A B : Type*} [Fintype A] [Fintype B]
    (ρ : Matrix (A × B) (A × B) ℂ) : Prop :=
  ∃ (n : ℕ) (p : Fin n → ℝ) (σ : Fin n → Matrix A A ℂ) (τ : Fin n → Matrix B B ℂ),
    (∀ t, 0 ≤ p t) ∧
      (∑ t, p t = 1) ∧
      (∀ t, CampbellLogNegativity.IsDensity (σ t) ∧ CampbellLogNegativity.IsDensity (τ t)) ∧
      ρ = ∑ t, (p t : ℂ) • (σ t ⊗ₖ τ t)

/-- Transpose the indices on the second party. -/
def CampbellLogNegativity.partialTranspose {A B : Type*}
    (ρ : Matrix (A × B) (A × B) ℂ) : Matrix (A × B) (A × B) ℂ :=
  fun i j => ρ (i.1, j.2) (j.1, i.2)

open Classical in
/-- The trace norm is the trace of the positive square root of Xᴴ * X. -/
noncomputable def CampbellLogNegativity.traceNorm {I J R : Type*}
    [Fintype I] [Fintype J] [RCLike R] (X : Matrix I J R) : ℝ :=
  RCLike.re (CFC.sqrt (Xᴴ * X)).trace

noncomputable def CampbellLogNegativity.logNegativity {A B : Type*}
    [Fintype A] [Fintype B] (ρ : Matrix (A × B) (A × B) ℂ) : ℝ :=
  Real.logb 2 (CampbellLogNegativity.traceNorm (CampbellLogNegativity.partialTranspose ρ))

/-- Apply the channel to AB and the identity to the local ancillas, in AA' | BB' order. -/
noncomputable def CampbellLogNegativity.extend {dA dB a b r : ℕ}
    (K : Fin r → Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ)
    (ρ : Matrix ((Fin dA × Fin a) × (Fin dB × Fin b))
      ((Fin dA × Fin a) × (Fin dB × Fin b)) ℂ) :
    Matrix ((Fin dA × Fin a) × (Fin dB × Fin b))
      ((Fin dA × Fin a) × (Fin dB × Fin b)) ℂ :=
  let reorder := Equiv.prodProdProdComm (Fin dA) (Fin dB) (Fin a) (Fin b)
  let L (k : Fin r) :=
    Matrix.reindex reorder reorder (K k ⊗ₖ (1 : Matrix (Fin a × Fin b) (Fin a × Fin b) ℂ))
  ∑ k, L k * ρ * (L k)ᴴ

/-- Equation (1), with separable inputs and arbitrary finite local ancillas. -/
noncomputable def CampbellLogNegativity.capSep {dA dB r : ℕ}
    (K : Fin r → Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ) : EReal :=
  ⨆ (a : ℕ) (b : ℕ)
    (σ : Matrix ((Fin dA × Fin a) × (Fin dB × Fin b))
      ((Fin dA × Fin a) × (Fin dB × Fin b)) ℂ)
    (_ : CampbellLogNegativity.IsDensity σ ∧ CampbellLogNegativity.IsSeparable σ),
    (CampbellLogNegativity.logNegativity (CampbellLogNegativity.extend K σ) : EReal)

/-- Equation (2), with the input log-negativity subtracted from the output log-negativity. -/
noncomputable def CampbellLogNegativity.capAssisted {dA dB r : ℕ}
    (K : Fin r → Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ) : EReal :=
  ⨆ (a : ℕ) (b : ℕ)
    (ρ : Matrix ((Fin dA × Fin a) × (Fin dB × Fin b))
      ((Fin dA × Fin a) × (Fin dB × Fin b)) ℂ)
    (_ : CampbellLogNegativity.IsDensity ρ),
    ((CampbellLogNegativity.logNegativity (CampbellLogNegativity.extend K ρ) -
        CampbellLogNegativity.logNegativity ρ : ℝ) : EReal)

/-- Campbell's Section VII question for all finite-dimensional bipartite CPTP maps. -/
def wishpool_target_prop : Prop :=
  ∀ (dA dB r : ℕ) (K : Fin r → Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ),
    ∑ k, (K k)ᴴ * K k = 1 →
      CampbellLogNegativity.capAssisted K = CampbellLogNegativity.capSep K
