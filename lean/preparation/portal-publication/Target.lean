import Mathlib

open Filter Topology
open scoped Classical

/-- Natural density through the proportions in `[0, N)`. -/
def erdos1979HasDensity (A : Set ℕ) (delta : ℝ) : Prop := by
  classical
  exact Tendsto
    (fun (N : ℕ) => (((Finset.range N).filter fun k => k ∈ A).card : ℝ) / (N : ℝ))
    atTop (nhds delta)

/-- The open interval `(n, m)` contains exactly one divisor of `N`. -/
def erdos1979ExactlyOneDivisorIn (n m N : ℕ) : Prop :=
  ∃! d, n < d ∧ d < m ∧ d ∣ N

/-- The one-divisor density. The divisor condition is periodic, so the density exists. -/
noncomputable def erdos1979OneDivisorDensity (n m : ℕ) : ℝ :=
  if h : ∃ delta, erdos1979HasDensity {N | erdos1979ExactlyOneDivisorIn n m N} delta then
    h.choose
  else 0

/-- Weak unimodality from `lo`, with both monotone pieces including the mode. -/
def erdos1979UnimodalFrom (f : ℕ → ℝ) (lo : ℕ) : Prop :=
  ∃ m0, lo ≤ m0 ∧
    (∀ a b, lo ≤ a → a ≤ b → b ≤ m0 → f a ≤ f b) ∧
    (∀ a b, m0 ≤ a → a ≤ b → f b ≤ f a)

/-- Erdős's 1979 unimodality suggestion for the open interval. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, erdos1979UnimodalFrom (fun m => erdos1979OneDivisorDensity n m) (n + 2)
