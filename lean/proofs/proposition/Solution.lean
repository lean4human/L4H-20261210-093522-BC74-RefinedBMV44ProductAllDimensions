-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Quantum.Analysis.RefinedBMV44

open scoped ComplexOrder MatrixOrder

private theorem bmv44_frozen_words :
    hagele44Words 4 4 = RefinedBMV.balancedWords 4 4 := by
  simp only [hagele44Words, RefinedBMV.balancedWords, List.map_cons, List.map_nil,
    List.cons_append, List.nil_append]

private theorem bmv44_frozen_eval {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ)
    (w : List Bool) : hagele44Eval A B w = RefinedBMV.evalWord A B w := by
  induction w with
  | nil => rfl
  | cons b w ih => cases b <;> simp only [hagele44Eval, RefinedBMV.evalWord, ih]

theorem wishpool_solution : wishpool_target_prop := by
  intro d A B hA hB
  unfold hagele44MeanTrace
  apply (le_div_iff₀ (by norm_num : (0 : ℝ) < 70)).2
  calc
    (Matrix.trace ((A * B) ^ 4)).re * 70 =
        70 * (Matrix.trace ((A * B) ^ 4)).re := mul_comm _ _
    _ ≤ ((hagele44Words 4 4).map fun w => (Matrix.trace (hagele44Eval A B w)).re).sum := by
      simpa only [bmv44_frozen_words, bmv44_frozen_eval] using
        RefinedBMV.product_bound44 A B hA hB
