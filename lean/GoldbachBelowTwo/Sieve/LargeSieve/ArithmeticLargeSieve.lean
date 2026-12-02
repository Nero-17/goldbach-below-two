import GoldbachBelowTwo.Sieve.LargeSieve.AdditiveLargeSieve

namespace GoldbachBelowTwo.Sieve

namespace ArithLS

open scoped BigOperators ComplexConjugate
open Finset

/-- `e(x n)` with the same normalisation as `additiveLargeSieve_Ico`. -/
noncomputable def ee (x : ℝ) (n : ℕ) : ℂ := Complex.exp (2 * Real.pi * Complex.I * x * n)

lemma ee_add (x y : ℝ) (n : ℕ) : ee (x + y) n = ee x n * ee y n := by
  unfold ee; rw [← Complex.exp_add]; congr 1; push_cast; ring

lemma ee_int (k : ℤ) (n : ℕ) : ee k n = 1 := by
  unfold ee
  have : (2 * Real.pi * Complex.I * ((k : ℝ) : ℂ) * (n : ℂ)) = ((k * n : ℤ) : ℂ) * (2 * Real.pi * Complex.I) := by
    push_cast; ring
  rw [this, Complex.exp_int_mul_two_pi_mul_I]

lemma ee_add_int (x : ℝ) (k : ℤ) (n : ℕ) : ee (x + k) n = ee x n := by
  rw [ee_add, ee_int, mul_one]

lemma ee_zero (n : ℕ) : ee 0 n = 1 := by simp [ee]

lemma norm_ee (x : ℝ) (n : ℕ) : ‖ee x n‖ = 1 := by
  unfold ee
  rw [Complex.norm_exp]
  simp

lemma ee_mul_conj (x : ℝ) (n : ℕ) : ee x n * conj (ee x n) = 1 := by
  rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, norm_ee]; simp

/-- `e(c n / p)` depends only on `n mod p`. -/
lemma ee_div_mod (c p n : ℕ) (hp : 0 < p) :
    ee ((c : ℝ) / p) n = ee ((c : ℝ) / p) (n % p) := by
  unfold ee
  have hn : (n : ℂ) = ((n % p : ℕ) : ℂ) + (p : ℂ) * ((n / p : ℕ) : ℂ) := by
    exact_mod_cast (Nat.mod_add_div n p).symm
  rw [hn, mul_add, Complex.exp_add]
  have hp' : (p : ℂ) ≠ 0 := by exact_mod_cast hp.ne'
  generalize n / p = m
  have : 2 * Real.pi * Complex.I * (((c : ℝ) / p : ℝ) : ℂ) * ((p : ℂ) * (m : ℂ))
      = ((c * m : ℕ) : ℤ) * (2 * Real.pi * Complex.I) := by
    push_cast; field_simp
  rw [this, Complex.exp_int_mul_two_pi_mul_I, mul_one]

/-- Orthogonality of additive characters modulo `p`. -/
lemma sum_ee_orth (p r s : ℕ) (hr : r < p) (hs : s < p) :
    ∑ c ∈ range p, ee ((c : ℝ) / p) r * conj (ee ((c : ℝ) / p) s) = if r = s then (p : ℂ) else 0 := by
  have hp : 0 < p := lt_of_le_of_lt (Nat.zero_le _) hr
  have hp' : (p : ℝ) ≠ 0 := by exact_mod_cast hp.ne'
  set w : ℂ := Complex.exp (2 * Real.pi * Complex.I * (((r : ℝ) - s) / p))
  have hterm : ∀ c : ℕ, ee ((c : ℝ) / p) r * conj (ee ((c : ℝ) / p) s) = w ^ c := by
    intro c
    unfold ee
    rw [← Complex.exp_conj, ← Complex.exp_add, ← Complex.exp_nat_mul]
    congr 1
    simp only [map_mul, Complex.conj_ofReal, Complex.conj_I, Complex.conj_natCast, map_ofNat]
    push_cast; ring
  simp_rw [hterm]
  split_ifs with hrs
  · subst hrs; simp [w]
  · have hw1 : w ≠ 1 := by
      intro h
      rcases Complex.exp_eq_one_iff.mp h with ⟨k, hk⟩
      have hk' : (((r : ℝ) - s) / p : ℂ) = k := by
        have h2 : (2 * Real.pi * Complex.I : ℂ) ≠ 0 := by
          simp [Real.pi_ne_zero, Complex.I_ne_zero]
        apply mul_left_cancel₀ h2
        rw [hk]; ring
      have hk'' : ((r : ℝ) - s) / p = k := by exact_mod_cast hk'
      have hk3 : (r : ℝ) - s = k * p := by field_simp at hk''; linarith
      have hk4 : (r : ℤ) - s = k * p := by exact_mod_cast hk3
      rcases lt_trichotomy k 0 with hk0 | hk0 | hk0
      · have : k * (p : ℤ) ≤ -p := by nlinarith
        omega
      · subst hk0; simp at hk4; omega
      · have : (p : ℤ) ≤ k * p := by nlinarith
        omega
    rw [geom_sum_eq hw1]
    have : w ^ p = 1 := by
      rw [← Complex.exp_nat_mul]
      have : (p : ℂ) * (2 * Real.pi * Complex.I * (((r : ℝ) - s) / p : ℂ)) =
          (((r : ℤ) - s : ℤ) : ℂ) * (2 * Real.pi * Complex.I) := by
        push_cast
        have hpc : (p : ℂ) ≠ 0 := by exact_mod_cast hp.ne'
        field_simp
      rw [this, Complex.exp_int_mul_two_pi_mul_I]
    rw [this]; simp

end ArithLS

end GoldbachBelowTwo.Sieve
