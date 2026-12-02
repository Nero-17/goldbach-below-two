import GoldbachBelowTwo.Core.Split
import GoldbachBelowTwo.Core.SingularSeries
import GoldbachBelowTwo.External.Premises
import GoldbachBelowTwo.Arithmetic.ExpBounds

/-!
# Theorem 4.1: every even `N ≥ 4` has `D_{2499/2500}(N) > 0`
-/

open Real

namespace GoldbachBelowTwo

/-- A verified Goldbach pair gives `D_b(N) > 0` with `r = 1`. -/
theorem D_pos_of_goldbach (b : ℝ) {N p q : ℕ} (hp : p.Prime) (hq : q.Prime) (h : p + q = N) :
    0 < D b N := by
  sorry

theorem all_even (P : AllEvenPremises) (N : ℕ) (hN : Even N) (h4 : 4 ≤ N) : 0 < D bAll N := by
  sorry

theorem all_even_liLiu (P : AllEvenPremises) (N : ℕ) (hN : Even N) (h4 : 4 ≤ N) :
    LiLiu bAll N := by
  sorry

end GoldbachBelowTwo
