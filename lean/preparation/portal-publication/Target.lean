import Mathlib

open Matrix Filter Topology
open scoped MatrixOrder ComplexOrder

noncomputable def GanKim.spectralPower {ι : Type} [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι ℂ) (p : ℝ) : Matrix ι ι ℂ :=
  cfc (fun x : ℝ => x ^ p) A

noncomputable def GanKim.logEuclideanMean {ι : Type} [Fintype ι] [DecidableEq ι]
    (t : ℝ) (A B : Matrix ι ι ℂ) : Matrix ι ι ℂ :=
  cfc Real.exp ((1 - t) • cfc Real.log A + t • cfc Real.log B)

open scoped Matrix.Norms.L2Operator in
noncomputable def GanKim.geometricMean {ι : Type} [Fintype ι] [DecidableEq ι]
    (A B : Matrix ι ι ℂ) : Matrix ι ι ℂ :=
  let halfPower := CFC.rpow A (1 / 2 : ℝ)
  let inverseHalfPower := CFC.rpow A (-1 / 2 : ℝ)
  halfPower * CFC.rpow (inverseHalfPower * B * inverseHalfPower) (1 / 2 : ℝ) *
    halfPower

noncomputable def GanKim.wassersteinMean {m : ℕ}
    (A B : Matrix (Fin m) (Fin m) ℂ) (t : ℝ) : Matrix (Fin m) (Fin m) ℂ :=
  let T := GanKim.geometricMean A⁻¹ B
  ((1 - t) ^ 2) • A + (t ^ 2) • B + (t * (1 - t)) • (A * T + T * A)

noncomputable def GanKim.powerMean {m : ℕ}
    (A B : Matrix (Fin m) (Fin m) ℂ) (t p : ℝ) : Matrix (Fin m) (Fin m) ℂ :=
  GanKim.spectralPower
    (GanKim.wassersteinMean (GanKim.spectralPower A p) (GanKim.spectralPower B p) t)
    (1 / p)

/-- Compare products of the leading eigenvalues in decreasing order. -/
def GanKim.weakLogMajorization {m : ℕ} (A B : Matrix (Fin m) (Fin m) ℂ) : Prop :=
  ∃ hA : A.IsHermitian, ∃ hB : B.IsHermitian, ∀ k : ℕ, k ≤ m →
    (∏ i : Fin (Fintype.card (Fin m)), if i.val < k then hA.eigenvalues₀ i else 1) ≤
    (∏ i : Fin (Fintype.card (Fin m)), if i.val < k then hB.eigenvalues₀ i else 1)

/-- Gan–Kim Conjecture 5.7 on Wasserstein power means. -/
def wishpool_target_prop : Prop :=
  ∀ (m : ℕ) (A B : Matrix (Fin m) (Fin m) ℂ), A.PosDef → B.PosDef →
    ∀ t : ℝ, 0 < t → t < 1 →
      (∀ p q : ℝ, 0 < p → p < q →
        GanKim.weakLogMajorization (GanKim.powerMean A B t p) (GanKim.powerMean A B t q)) ∧
      Tendsto (fun p : ℝ => GanKim.powerMean A B t p) (𝓝[>] 0)
        (𝓝 (GanKim.logEuclideanMean t A B))
