-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Zeros.LeeYang.QuiverTreeIsingRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Zeros.LeeYang.QuiverTreeIsingRefutation.result
  intro V E _ _ _ _ src tgt hTree
  exact h V E src tgt ⟨hTree.nonloop, hTree.distinct, hTree.isTree⟩
