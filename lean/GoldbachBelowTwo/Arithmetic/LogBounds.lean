import GoldbachBelowTwo.Core.Defs

/-!
# Rational enclosures of the logarithms used in the paper

* `log (500000/349999) ≤ logUpper`, from the Mercator series of `-log (1 - x)`,
  `x = 150001/500000`, with 25 terms and the geometric tail `x^26/(1-x)`
  (Mathlib `Real.abs_log_sub_add_sum_range_le`).
* `log (1/b170) < 3/8`, from `exp (3/8) ≥ 1 + 3/8 + (3/8)^2/2 = 185/128 > 1/b170`.
-/

open Real

namespace GoldbachBelowTwo

/-- `x = 1 - b170 = 150001/500000`. -/
noncomputable def xLog : ℝ := 150001 / 500000

/-- 25-term Mercator upper bound for `log (500000/349999)`. -/
noncomputable def logUpper : ℝ :=
  (∑ i ∈ Finset.range 25, xLog ^ (i + 1) / (i + 1)) + xLog ^ 26 / (1 - xLog)

theorem log_ratio_le_logUpper : Real.log (500000 / 349999) ≤ logUpper := by
  sorry

theorem log_inv_b170_eq : Real.log (1 / b170) = Real.log (500000 / 349999) := by
  sorry

theorem log_inv_b170_lt : Real.log (1 / b170) < 3 / 8 := by
  sorry

end GoldbachBelowTwo
