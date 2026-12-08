import Mathlib

/-- The rising-factorial factor in the coefficient of equation (15). -/
noncomputable def KarpZhang42LogConcave.coeff (k : ℕ) (t : ℝ) : ℝ :=
  (ascPochhammer ℝ (2 * k)).eval t /
    ((ascPochhammer ℝ k).eval (t + 1) * (k.factorial : ℝ))

/-- Log-concavity in Definition 1.1, including its interval support condition. -/
def KarpZhang42LogConcave.IsLogConcave (h : ℕ → ℝ) : Prop :=
  (∀ k, 0 ≤ h k) ∧
  (∃ k, h k ≠ 0) ∧
  (∀ k, 1 ≤ k → h (k - 1) * h (k + 1) ≤ h k ^ 2) ∧
  (∀ N, h N = 0 → (∀ i, h (N + i) = 0) ∨ (∀ i ≤ N, h (N - i) = 0))

/-- The degree-m coefficient of the generalized Turánian. -/
noncomputable def KarpZhang42LogConcave.delta (h : ℕ → ℝ) (μ α β : ℝ) (m : ℕ) : ℝ :=
  ∑ k ∈ Finset.range (m + 1), h k * h (m - k) *
    (KarpZhang42LogConcave.coeff k (μ + α) * KarpZhang42LogConcave.coeff (m - k) (μ + β) -
      KarpZhang42LogConcave.coeff k μ * KarpZhang42LogConcave.coeff (m - k) (μ + α + β))

/-- The log-concavity clause of Karp and Zhang's Conjecture 4.2. -/
def wishpool_target_prop : Prop :=
  ∀ (h : ℕ → ℝ) (μ α β : ℝ) (m : ℕ),
    0 ≤ μ → 0 ≤ α → 0 ≤ β →
    KarpZhang42LogConcave.IsLogConcave h → 0 ≤ KarpZhang42LogConcave.delta h μ α β m
