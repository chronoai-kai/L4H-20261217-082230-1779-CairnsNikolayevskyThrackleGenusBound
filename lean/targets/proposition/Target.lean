import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

abbrev P30 := ℝ × ℝ × ℝ

def surface30 (g : ℕ) (p : P30) : Prop :=
  p.2.2 ^ 2 = (((3 : ℝ) * g + 2) ^ 2 - p.1 ^ 2 - p.2.1 ^ 2) *
    ∏ i : Fin g, ((p.1 - 3 * ((i.val : ℝ) + 1)) ^ 2 + p.2.1 ^ 2 - 1)

def drawing30 {n m : ℕ} (p : Fin n → P30) (a b : Fin m → Fin n)
    (c : Fin m → ℝ → P30) : Prop :=
  Function.Injective p ∧ (∀ i, a i < b i) ∧
  Function.Injective (fun i => (a i, b i)) ∧
  (∀ i, c i 0 = p (a i) ∧ c i 1 = p (b i) ∧
    ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) (c i) ∧ Set.InjOn (c i) (Set.Icc 0 1) ∧
    (∀ t ∈ Set.Icc (0 : ℝ) 1, deriv (c i) t ≠ 0) ∧
    ∀ t ∈ Set.Ioo (0 : ℝ) 1, ∀ v, c i t ≠ p v) ∧
  ∀ i j, i ≠ j →
    (∃! z : ℝ × ℝ, z.1 ∈ Set.Icc (0 : ℝ) 1 ∧ z.2 ∈ Set.Icc (0 : ℝ) 1 ∧
      c i z.1 = c j z.2) ∧
    ∀ t ∈ Set.Icc (0 : ℝ) 1, ∀ u ∈ Set.Icc (0 : ℝ) 1, c i t = c j u →
      ∀ r : ℝ, deriv (c i) t ≠ r • deriv (c j) u

def wishpool_target_prop : Prop :=
  ∀ (g n m : ℕ) (p : Fin n → P30) (a b : Fin m → Fin n) (c : Fin m → ℝ → P30),
    drawing30 p a b c → (∀ v, surface30 g (p v)) →
    (∀ i, ∀ t ∈ Set.Icc (0 : ℝ) 1, surface30 g (c i t)) → m ≤ n + 2 * g