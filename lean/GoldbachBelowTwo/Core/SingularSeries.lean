import GoldbachBelowTwo.Core.Defs

/-!
# The singular factor `C_N` and the normalisation `H_N` (paper §1)

`C_2 = ∏_{ℓ > 2} (1 - 1/(ℓ-1)^2)` (twin-prime constant, as a `tprod` over odd primes),
`C_N = C_2 ∏_{ℓ ∣ N, ℓ > 2} (ℓ-1)/(ℓ-2)`, `H_N = C_N N / (log N)^2`.

We prove `C_2 ≥ 1/2` (whether or not Lean's `tprod` sees the product as multipliable:
every finite partial product is `≥ 1/2` by telescoping), hence `H_N > 0` for `N ≥ 2`.
-/

open Real

namespace GoldbachBelowTwo

/-- The odd primes. -/
def OddPrime : Type := {ℓ : ℕ // ℓ.Prime ∧ 2 < ℓ}

/-- The local factor `1 - 1/(ℓ-1)^2` of the twin-prime constant. -/
noncomputable def twinFactor (ℓ : ℕ) : ℝ := 1 - 1 / ((ℓ : ℝ) - 1) ^ 2

/-- The twin-prime constant `C_2`. -/
noncomputable def C2 : ℝ := ∏' ℓ : OddPrime, twinFactor ℓ.1

/-- The singular factor `C_N`. -/
noncomputable def CN (N : ℕ) : ℝ :=
  C2 * ∏ ℓ ∈ N.primeFactors.filter (fun ℓ => 2 < ℓ), (((ℓ : ℝ) - 1) / ((ℓ : ℝ) - 2) : ℝ)

/-- The normalisation `H_N = C_N N / (log N)^2`. -/
noncomputable def H (N : ℕ) : ℝ := CN N * N / (Real.log N) ^ 2

/-- Telescoping: `∏_{n=2}^{M} (1 - 1/n^2) = (M+1)/(2M)` for `M ≥ 1`. -/
theorem prod_one_sub_inv_sq (M : ℕ) (hM : 1 ≤ M) :
    ∏ n ∈ Finset.Icc 2 M, (1 - 1 / (n : ℝ) ^ 2) = ((M : ℝ) + 1) / (2 * (M : ℝ)) := by
  sorry

/-- Every finite partial product of `C_2` is at least `1/2`. -/
theorem half_le_finset_prod (s : Finset OddPrime) :
    (1 / 2 : ℝ) ≤ ∏ ℓ ∈ s, twinFactor ℓ.1 := by
  sorry

theorem half_le_C2 : (1 / 2 : ℝ) ≤ C2 := by
  sorry

theorem C2_pos : 0 < C2 := by
  sorry

theorem CN_pos (N : ℕ) : 0 < CN N := by
  sorry

theorem C2_le_CN (N : ℕ) : C2 ≤ CN N := by
  sorry

theorem H_pos {N : ℕ} (hN : 2 ≤ N) : 0 < H N := by
  sorry

end GoldbachBelowTwo
