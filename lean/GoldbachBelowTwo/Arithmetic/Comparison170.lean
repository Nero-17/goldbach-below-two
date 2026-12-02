import GoldbachBelowTwo.Arithmetic.LogBounds
import GoldbachBelowTwo.Certificates.Data

/-!
# Final comparison of Theorem 3.12

`prelog - badPrice · log (500000/349999) > 3439258/10^12` (margin ≈ 5·10^{-13}).
-/

open Real

namespace GoldbachBelowTwo

theorem comparison_logUpper : (3439258 : ℝ) / 10 ^ 12 < Cert.prelog - Cert.badPrice * logUpper := by
  sorry

theorem comparison170 :
    (3439258 : ℝ) / 10 ^ 12 < Cert.prelog - Cert.badPrice * Real.log (500000 / 349999) := by
  sorry

end GoldbachBelowTwo
