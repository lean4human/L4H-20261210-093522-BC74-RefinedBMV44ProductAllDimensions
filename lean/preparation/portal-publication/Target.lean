import Mathlib

open scoped ComplexOrder MatrixOrder

/-- Ordered words with the specified counts of the first and second letters. -/
def hagele44Words : ℕ → ℕ → List (List Bool)
  | 0, 0 => [[]]
  | 0, b + 1 => (hagele44Words 0 b).map (false :: ·)
  | a + 1, 0 => (hagele44Words a 0).map (true :: ·)
  | a + 1, b + 1 =>
    (hagele44Words a (b + 1)).map (true :: ·) ++
      (hagele44Words (a + 1) b).map (false :: ·)

/-- Multiply the factors in word order, with true denoting the first factor. -/
noncomputable def hagele44Eval {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) :
    List Bool → Matrix (Fin d) (Fin d) ℂ
  | [] => 1
  | true :: w => A * hagele44Eval A B w
  | false :: w => B * hagele44Eval A B w

/-- The mean of the real parts of the seventy word traces. -/
noncomputable def hagele44MeanTrace {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  ((hagele44Words 4 4).map fun w => (Matrix.trace (hagele44Eval A B w)).re).sum / 70

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (A B : Matrix (Fin d) (Fin d) ℂ),
    A.PosSemidef → B.PosSemidef →
      (Matrix.trace ((A * B) ^ 4)).re ≤ hagele44MeanTrace A B
