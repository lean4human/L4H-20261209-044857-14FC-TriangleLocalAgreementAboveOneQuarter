import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Function.Floor

open MeasureTheory Set

/-- Locality with three independent uniform sources and measurable conditional probabilities. -/
def TriangleLocal (p : Fin 4 → Fin 4 → Fin 4 → ℝ) : Prop :=
  ∃ pA pB pC : Fin 4 → ℝ → ℝ → ℝ,
    (∀ a, Measurable (Function.uncurry (pA a))) ∧
    (∀ b, Measurable (Function.uncurry (pB b))) ∧
    (∀ c, Measurable (Function.uncurry (pC c))) ∧
    (∀ a x y, 0 ≤ pA a x y) ∧ (∀ b x y, 0 ≤ pB b x y) ∧ (∀ c x y, 0 ≤ pC c x y) ∧
    (∀ x y, ∑ a, pA a x y = 1) ∧ (∀ x y, ∑ b, pB b x y = 1) ∧ (∀ x y, ∑ c, pC c x y = 1) ∧
    ∀ a b c, p a b c = ∫ t in Icc (0 : ℝ) 1 ×ˢ (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1),
      pA a t.2.1 t.2.2 * pB b t.2.2 t.1 * pC c t.1 t.2.1

/-- Invariance under party permutations and joint permutations of the four outcome labels. -/
def TriangleFullySymmetric (p : Fin 4 → Fin 4 → Fin 4 → ℝ) : Prop :=
  (∀ π : Equiv.Perm (Fin 3), ∀ o : Fin 3 → Fin 4,
      p (o (π 0)) (o (π 1)) (o (π 2)) = p (o 0) (o 1) (o 2)) ∧
    ∀ σ : Equiv.Perm (Fin 4), ∀ a b c, p (σ a) (σ b) (σ c) = p a b c

/-- Probability that all three outputs agree. -/
def triangleAgreement (p : Fin 4 → Fin 4 → Fin 4 → ℝ) : ℝ := ∑ k, p k k k

/-- The existence proposition in the Open Problem of Bäumer et al. (arXiv:2405.08939v1, §V). -/
def wishpool_target_prop : Prop :=
  ∃ p : Fin 4 → Fin 4 → Fin 4 → ℝ,
    TriangleLocal p ∧ TriangleFullySymmetric p ∧ (1 : ℝ) / 4 < triangleAgreement p
