-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233123SquareStrip

open D5.S3.Combinatorics.TraceAvoidingArrays

private theorem hardinA233123_count_eq (n : ℕ) :
    hardinA233123Count n = HardinA233123SquareStrip.a n := by
  unfold hardinA233123Count HardinA233123SquareStrip.a
  apply congrArg Finset.card
  apply Finset.ext
  intro a
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, hardinA233123_count_eq] using
    HardinA233123SquareStrip.result
