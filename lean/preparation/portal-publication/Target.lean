import Mathlib

open Matrix

-- Source §1: Minkowski product x·y = x⁰y⁰ - x¹y¹ - x²y² - x³y³.
def mdot (x y : Fin 4 → ℝ) : ℝ :=
  x 0 * y 0 - x 1 * y 1 - x 2 * y 2 - x 3 * y 3

-- Source §1: forward-causal cone V₊ = {x ∈ ℝ⁴ : x⁰ ≥ 0, x² ≥ 0}.
def Vplus (x : Fin 4 → ℝ) : Prop :=
  0 ≤ x 0 ∧ 0 ≤ mdot x x

def eta : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.diagonal ![1, -1, -1, -1]

-- SO⁺(1,3).
def SOplus : Set (Matrix (Fin 4) (Fin 4) ℝ) :=
  {Λ | Λᵀ * eta * Λ = eta ∧ Λ.det = 1 ∧ 0 < Λ 0 0}

-- Source §1: parity 𝒫x = (x⁰,-x¹,-x²,-x³).
def parity (x : Fin 4 → ℝ) : Fin 4 → ℝ :=
  fun μ => if μ = 0 then x μ else -x μ

def parityEv {m : ℕ} (e : Fin m → Fin 4 → ℝ) : Fin m → Fin 4 → ℝ :=
  fun i => parity (e i)

-- Labelled chirality (no permutation symmetry): Λ e ≠ 𝒫 e for every Λ ∈ SO⁺(1,3).
def labelledChiral {m : ℕ} (e : Fin m → Fin 4 → ℝ) : Prop :=
  ∀ Λ ∈ SOplus, (fun i => Λ *ᵥ e i) ≠ parityEv e

-- D(e) = det[p q a b]: the 4×4 matrix whose columns are the four momenta.
def detVar (e : Fin 4 → Fin 4 → ℝ) : ℝ :=
  (Matrix.of fun μ i => e i μ).det

def wishpool_target_prop : Prop :=
  -- D is continuous, Lorentz invariant, parity odd, and sufficient on V₊⁴
  (Continuous detVar ∧
    (∀ e : Fin 4 → Fin 4 → ℝ, ∀ Λ ∈ SOplus, detVar (fun i => Λ *ᵥ e i) = detVar e) ∧
    (∀ e : Fin 4 → Fin 4 → ℝ, detVar (parityEv e) = -detVar e) ∧
    (∀ e : Fin 4 → Fin 4 → ℝ, (∀ i, Vplus (e i)) → labelledChiral e → detVar e ≠ 0)) ∧
  -- at most three forward-causal momenta: every event is achiral
  (∀ k : ℕ, k ≤ 3 → ∀ e : Fin k → Fin 4 → ℝ, (∀ i, Vplus (e i)) → ¬ labelledChiral e)
