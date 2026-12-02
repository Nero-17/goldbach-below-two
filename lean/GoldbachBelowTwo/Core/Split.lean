import GoldbachBelowTwo.Core.Defs

/-!
# The splitting identity (1.1): `D_b(N) = D_{1,2}(N) - B_b(N)`

A prime-or-semiprime remainder either satisfies the factor bound or is an
excluded semiprime, never both (unique factorisation).
-/

namespace GoldbachBelowTwo

/-- Unique ordered factorisation of a semiprime. -/
theorem semiprime_unique {r q r' q' : ℕ} (hr : r.Prime) (hq : q.Prime) (hr' : r'.Prime)
    (hq' : q'.Prime) (hrq : r ≤ q) (hrq' : r' ≤ q') (h : r * q = r' * q') :
    r = r' ∧ q = q' := by
  sorry

/-- A prime is not a product of two primes. -/
theorem prime_ne_mul_primes {m r q : ℕ} (hm : m.Prime) (hr : r.Prime) (hq : q.Prime) :
    m ≠ r * q := by
  sorry

theorem twoFactor_iff (b : ℝ) (m : ℕ) : TwoFactor m ↔ FactorOK b m ∨ Excluded b m := by
  sorry

theorem not_factorOK_and_excluded (b : ℝ) (m : ℕ) : ¬ (FactorOK b m ∧ Excluded b m) := by
  sorry

theorem B_le_D12 (b : ℝ) (N : ℕ) : B b N ≤ D12 N := by
  sorry

/-- Equation (1.1) of the paper. -/
theorem D12_eq_D_add_B (b : ℝ) (N : ℕ) : D12 N = D b N + B b N := by
  sorry

theorem D_eq_D12_sub_B (b : ℝ) (N : ℕ) : D b N = D12 N - B b N := by
  sorry

/-- A prime remainder (Goldbach representation) gives a Li–Liu representation with `r = 1`. -/
theorem factorOK_of_prime (b : ℝ) {m : ℕ} (hm : m.Prime) : FactorOK b m := Or.inl hm

/-- `D_b(N) > 0` is exactly the Li–Liu proposition. -/
theorem liLiu_iff_D_pos (b : ℝ) (N : ℕ) : LiLiu b N ↔ 0 < D b N := by
  sorry

end GoldbachBelowTwo
