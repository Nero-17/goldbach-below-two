import GoldbachBelowTwo.Core.Split
import GoldbachBelowTwo.Core.SingularSeries
import GoldbachBelowTwo.External.Premises
import GoldbachBelowTwo.Arithmetic.LogBounds

/-!
# Corollary 5.2: infinitely many primes `p` with `p + 2 = r q`, `r ≤ q^{0.699998}`
-/

open Real Filter

namespace GoldbachBelowTwo

open Classical in
/-- `#{p ≤ x : p prime, FactorOK b170 (p + 2)}`. -/
noncomputable def goodCount (x : ℕ) : ℕ :=
  ((Finset.range (x + 1)).filter (fun p => p.Prime ∧ FactorOK b170 (p + 2))).card

theorem chenCount_le_good_add_wedge (x : ℕ) : chenCount x ≤ goodCount x + wedgeCount x := by
  sorry

theorem U_tendsto : Tendsto U atTop atTop := by
  sorry

/-- `1.2759 - 3.27 log(1/b) > 0.04965`. -/
theorem shift_two_margin : (4965 / 100000 : ℝ) < 12759 / 10000 - 327 / 100 * Real.log (1 / b170) := by
  sorry

theorem shift_two (P : ShiftTwoPremises) :
    Set.Infinite {p : ℕ | p.Prime ∧ FactorOK b170 (p + 2)} := by
  sorry

end GoldbachBelowTwo
