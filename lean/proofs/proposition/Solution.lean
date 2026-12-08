-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.Analytic.KarpZhangCatalanPower.Result

theorem wishpool_solution : wishpool_target_prop := by
  intro h μ α β m hμ hα hβ hh
  exact (D5.S3.Analytic.KarpZhangCatalanPower.Result.result h μ α β m hμ hα hβ).1 hh
