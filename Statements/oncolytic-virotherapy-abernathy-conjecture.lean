import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.NormedSpace.Basic

/-!
# Global dynamics conjecture for the Abernathy--Abernathy--Stevens oncolytic virotherapy model

Source problem: `oncolytic-virotherapy-abernathy-conjecture` (Left to Solve, biology track), after
Abernathy, Abernathy & Stevens, "A mathematical model for tumor growth and treatment using virotherapy",
AIMS Mathematics 5(5) (2020) 4136--4150, doi:10.3934/math.2020265.

The nondimensional system on ℝ⁴_≥₀:
  U' = U(1 - I - U) - UV - UE
  I' = UV - γ·I·E - δ_I·I
  E' = c·I - δ_E·E
  V' = N + α·δ_I·I - δ_V·V

with parameter values (Kim et al., via AAS 2020):
  γ = 1,    δ_I = 3.22581,    c = 13579.6
  δ_E = 1.12903,  α = 30.1451,    δ_V = 7.41935
  N ∈ (0, δ_V) is the free viral infusion rate.

The cure state P₀ = (0, 0, 0, N/δ_V) is GAS for N > δ_V (AAS 2020).
For N < δ_V there is a unique positive equilibrium P* (AAS 2020).

Conjecture (AAS 2020):
  (a) if N₀ < N < δ_V, every solution with U(0) > 0 converges to P*.

This file states part (a) for one explicit rational N with N₀ < N < δ_V.
-/

namespace Bio.oncolytic_virotherapy_abernathy_conjecture

/-- The system parameters from Abernathy, Abernathy & Stevens (2020), via Kim et al. -/
noncomputable def gamma  : ℝ := 1
noncomputable def delta_I : ℝ := 3.22581
noncomputable def c      : ℝ := 13579.6
noncomputable def delta_E : ℝ := 1.12903
noncomputable def alpha  : ℝ := 30.1451
noncomputable def delta_V : ℝ := 7.41935

/-- The right-hand side of the ABC--AAS 2020 virotherapy system. -/
noncomputable def rhs (N : ℝ) : ℝ × ℝ × ℝ × ℝ → ℝ × ℝ × ℝ × ℝ :=
  fun x =>
    let U := x.1
    let I := x.2.1
    let E := x.2.2.1
    let V := x.2.2.2
    (U * (1 - I - U) - U * V - U * E,
     U * V - gamma * I * E - delta_I * I,
     c     * I  - delta_E * E,
     N     + alpha * delta_I * I - delta_V * V)

/-- A forward solution at the parameter `N`: a curve in ℝ⁴_≥₀ satisfying the ODE. -/
def IsForwardSolution (N : ℝ) (x : ℝ → ℝ × ℝ × ℝ × ℝ) : Prop :=
  ∀ t : ℝ, 0 ≤ t →
    HasDerivWithinAt x (rhs N (x t)) (Set.Ici 0) t

/--
The conjecture (part a) for one explicit rational N:
Every forward solution with U(0) > 0 converges to an equilibrium `e` of the
system in the open positive octant.

The canonical equilibrium of AAS 2020 is the unique positive equilibrium P*;
the hypothesis `N < δ_V` is the regime where P* exists and is unique.

We take N = 8.5 × 10⁻⁴ (N₀ ≈ 8.19 × 10⁻⁴, δ_V = 7.41935, so N₀ < N < δ_V).
-/
theorem statement :
    let N : ℝ := (8.5:ℝ) / 10000
    N < delta_V →
    ∀ x : ℝ → ℝ × ℝ × ℝ × ℝ,
      IsForwardSolution N x →
      0 < (x 0).1 →
      ∃ e : ℝ × ℝ × ℝ × ℝ,
        rhs N e = (0, 0, 0, 0) ∧
        0 < e.1 ∧ 0 < e.2.1 ∧ 0 < e.2.2.1 ∧ 0 < e.2.2.2 ∧
        Tendsto x atTop (𝓝 e) :=
  sorry

end Bio.oncolytic_virotherapy_abernathy_conjecture
