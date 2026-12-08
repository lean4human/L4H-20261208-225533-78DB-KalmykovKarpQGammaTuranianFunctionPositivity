import Mathlib

/-- Kalmykov–Karp's doubly positive sequences (arXiv:1702.03788v1, p. 3). -/
def KalmykovKarpQGamma.DoublyPositive (g : ℕ → ℝ) : Prop :=
  (∃ n, g n ≠ 0) ∧ (∀ n, 0 ≤ g n) ∧
    (∀ n : ℕ, 1 ≤ n → g (n - 1) * g (n + 1) ≤ g n ^ 2) ∧
    (∀ a b c, a < b → b < c → g a ≠ 0 → g c ≠ 0 → g b ≠ 0)

/-- The reciprocal of (6), with its product value at the nonpositive integers. -/
noncomputable def KalmykovKarpQGamma.reciprocal (q t : ℝ) : ℝ :=
  (∏' j : ℕ, (1 - q ^ (t + j))) /
    ((∏' j : ℕ, (1 - q ^ ((j : ℝ) + 1))) * (1 - q) ^ (1 - t))

/-- The reciprocal q-gamma series in (16). -/
noncomputable def KalmykovKarpQGamma.series (q t x : ℝ) (g : ℕ → ℝ) : ℝ :=
  ∑' n : ℕ, g n * x ^ n * KalmykovKarpQGamma.reciprocal q (t + n)

/-- The radius of (16) at the unshifted parameter. -/
noncomputable def KalmykovKarpQGamma.radius (q t : ℝ) (g : ℕ → ℝ) : ENNReal :=
  (FormalMultilinearSeries.ofScalars ℝ
    (fun n => g n * KalmykovKarpQGamma.reciprocal q (t + n))).radius

/-- The function positivity clause of Kalmykov–Karp Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ q : ℝ, 0 < q → q < 1 →
    ∀ g : ℕ → ℝ, KalmykovKarpQGamma.DoublyPositive g →
      ∀ μ α β : ℝ, 0 < α → 0 < β → max (-β) (-1) ≤ μ →
        ∀ x : ℝ, 0 < x → ENNReal.ofReal x < KalmykovKarpQGamma.radius q μ g →
          0 < KalmykovKarpQGamma.series q (μ + α) x g *
                KalmykovKarpQGamma.series q (μ + β) x g -
              KalmykovKarpQGamma.series q μ x g *
                KalmykovKarpQGamma.series q (μ + α + β) x g
