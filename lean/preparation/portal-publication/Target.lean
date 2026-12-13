import Mathlib

def wishpool_target_prop : Prop := (
∀ (m n : ℕ) (lam : Fin m → Fin n → ℝ)
    (α : Fin m → ℝ) (β : Fin n → ℝ) (ρ : ℝ),
  0 < m →
  0 < n →
  (∀ i j, 0 < lam i j) →
  (∀ i, α i = Finset.sum Finset.univ (fun j => lam i j)) →
  (∀ j, β j = Finset.sum Finset.univ (fun i => lam i j)) →
  ρ ≤ 2 →
  let f : ℝ → ℝ := fun t =>
    (Finset.prod Finset.univ (fun i => Real.Gamma (1 + α i * t)) *
      Finset.prod Finset.univ (fun j => Real.Gamma (1 + β j * t))) /
      Real.rpow
        (Finset.prod Finset.univ (fun i =>
          Finset.prod Finset.univ (fun j => Real.Gamma (1 + lam i j * t)))) ρ
  let D : ℝ → ℝ := fun s =>
    s * (Finset.sum Finset.univ (fun i => 1 / (Real.exp (s / α i) - 1)) +
      Finset.sum Finset.univ (fun j => 1 / (Real.exp (s / β j) - 1)) -
      ρ * Finset.sum Finset.univ (fun i =>
        Finset.sum Finset.univ (fun j => 1 / (Real.exp (s / lam i j) - 1))))
  let σ : MeasureTheory.Measure ℝ :=
    ((MeasureTheory.volume : MeasureTheory.Measure ℝ).restrict (Set.Ioi (0 : ℝ))).withDensity
      (fun s => ENNReal.ofReal (D s))
  (∀ s : ℝ, 0 < s → 0 ≤ D s) ∧
  σ (Set.Iic (0 : ℝ)) = 0 ∧
  ∀ t : ℝ, 0 < t →
    MeasureTheory.Integrable (fun s : ℝ => Real.exp (-(t * s))) σ ∧
    iteratedDeriv 2 (fun x : ℝ => Real.log (f x)) t =
      MeasureTheory.integral σ (fun s : ℝ => Real.exp (-(t * s)))

)
