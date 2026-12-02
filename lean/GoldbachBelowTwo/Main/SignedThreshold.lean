import GoldbachBelowTwo.Core.Split
import GoldbachBelowTwo.External.Premises
import GoldbachBelowTwo.Arithmetic.Comparison170

/-!
# Theorem 3.12: an explicit threshold for `1 + 1.70`

For every even `N ≥ E_7(14000)`, `D_{0.699998}(N) > (3439258/10^12) H_N`.
-/

open Real

namespace GoldbachBelowTwo

theorem E7_ge_two : 2 ≤ E 7 14000 := by
  sorry

/-- Pointwise counting: `18 D_{1,2}(N) ≥ Σ w - Σ_{≥3 factors} w⁺`. -/
theorem eighteen_D12_ge (N : ℕ) (w : ℕ → ℝ) (hw : ∀ m, TwoFactor m → w m ≤ 18) :
    primeSum N w - positivePartSum N w ≤ 18 * (D12 N : ℝ) := by
  sorry

theorem signed_pointwise (P : SignedSievePremises) (N : ℕ) (hN : Even N)
    (hN0 : E 7 14000 ≤ N) : (3439258 / 10 ^ 12 : ℝ) * H N < D b170 N := by
  sorry

theorem signed_liLiu (P : SignedSievePremises) (N : ℕ) (hN : Even N)
    (hN0 : E 7 14000 ≤ N) : LiLiu b170 N := by
  sorry

end GoldbachBelowTwo
