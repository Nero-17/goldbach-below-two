import Mathlib

/-!
# `e^{42.83} < 4·10^18` (paper §4: the verified Goldbach range covers `log N < 42.83`)
-/

namespace GoldbachBelowTwo

theorem exp_4283_lt : Real.exp (4283 / 100) < 4 * 10 ^ 18 := by
  sorry

/-- If `N ≥ 1` and `log N < 42.83` then `N ≤ 4·10^18`. -/
theorem le_of_log_lt {N : ℕ} (hN : 1 ≤ N) (h : Real.log N < 4283 / 100) : N ≤ 4 * 10 ^ 18 := by
  sorry

end GoldbachBelowTwo
