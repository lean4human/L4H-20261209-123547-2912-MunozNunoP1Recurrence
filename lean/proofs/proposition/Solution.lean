-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.StatisticalMechanics.CellularAutomata.MunozNunoEdgeRecurrence

theorem wishpool_solution : wishpool_target_prop := by
  intro n r hn hr₀ hr₁
  obtain ⟨_, _, _, _, _, absorbing, divisible, indivisible⟩ :=
    MunozNuno.all_ring_classification hn hr₀ hr₁
  exact ⟨absorbing, divisible, indivisible⟩
