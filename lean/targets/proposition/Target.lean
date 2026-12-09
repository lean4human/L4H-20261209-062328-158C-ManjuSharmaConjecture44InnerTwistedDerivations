import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.Matrix.ToLin

/-- Manju–Sharma, arXiv:2412.03507v2, Conjecture 4.4, with the hypotheses of 4.3. -/
def wishpool_target_prop : Prop :=
  ∀ (p k : ℕ), p.Prime → k ≠ 1 → 3 ≤ p ^ k →
  ∀ (K : Type) [Field K] [NumberField K] [IsCyclotomicExtension {p ^ k} ℚ K]
    [NeZero (p ^ k)] (ζ : K) (hζ : IsPrimitiveRoot ζ (p ^ k)),
  let O := NumberField.RingOfIntegers K
  let z := hζ.toInteger
  ∀ (pb : PowerBasis ℤ O), pb.gen = z → pb.dim = p ^ (k - 1) * (p - 1) →
  ∀ (σ τ : O →ₐ[ℤ] O), σ ≠ τ →
  ∀ (u v e m : ℕ),
    u < p ^ k → v < p ^ k → Nat.Coprime u (p ^ k) → Nat.Coprime v (p ^ k) →
    u ≠ v → σ z = z ^ u → τ z = z ^ v → 0 < m → ¬ p ∣ m →
    v = u + p ^ e * m →
  ∀ (D : O →ₗ[ℤ] O), (∀ x y, D (x * y) = D x * τ y + σ x * D y) →
  let A := Algebra.leftMulMatrix pb.basis (τ z - σ z)
  let C := fun i => pb.basis.repr (D z) i
  let inner := ∃ γ : O, ∀ x : O, D x = γ * τ x - σ x * γ
  let integralTest := ∃ X : Fin pb.dim → ℤ, ∀ i,
    ((p : ℚ) ^ e)⁻¹ *
      Matrix.mulVec (A.adjugate.map (Int.castRingHom ℚ)) (fun j => (C j : ℚ)) i =
        (X i : ℚ)
  (inner ↔ integralTest) ∧
    ((∀ i, (p : ℤ) ^ e ∣ C i) → inner) ∧
    ((∀ i, (p : ℤ) ∣ C i) → inner)
