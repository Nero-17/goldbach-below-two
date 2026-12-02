import GoldbachBelowTwo.Distribution.Statements

/-!
# R2, step 1: Cauchy–Schwarz opening of the convolution (Chan App. A, first Cauchy)

The convolution `localConvolution` (`dist-convolution`) is rewritten with the outer pair
`(q, m)` (the `γ₁`-modulus and the long variable) outside, and the inner moduli `(s, r)` and
the short variable `n` inside:
```
conv = ∑_{q ∼ Q, m ∼ V} γ₁(q) β(m) X(q, m),
X(q, m) = ∑_{s ∼ S, r ∼ R} γ₂(s) γ₃(r) ∑_{n ∼ U} α(n) (1_{nm ≡ N (qsr)} - 1_{(nm,qsr)=1}/φ(qsr)).
```
Cauchy–Schwarz in `(q, m)` and the smooth majorant `ψ(q/Q) ψ(m/V)` (`ψ = 1` on `[1,2]`,
`ψ ≥ 0`) give (`dispersion_cauchy`, **proved**)
```
conv² ≤ (#dyadic Q · ∑_{m ∼ V} τ(m)^{2B}) · ∑_{1 ≤ q ≤ 5Q/2, 1 ≤ m ≤ 5V/2} ψ(q/Q) ψ(m/V) X(q,m)².
```
This is the "first Cauchy inequality keeping the `s`-sum inside the square" of
`distribution.tex` (two cusps paragraph) and medium.md (10) ("初次Cauchy").
-/

open Finset Real

namespace GoldbachBelowTwo.Distribution.R2

open GoldbachBelowTwo.Distribution

/-- Inner modulus pairs `(s, r)`. -/
noncomputable def innerPairs (S R : ℝ) : Finset (ℕ × ℕ) := dyadic S ×ˢ dyadic R

/-- Outer pairs `(q, m)` (support of `γ₁(q) β(m)`). -/
noncomputable def outerPairs (Q V : ℝ) : Finset (ℕ × ℕ) := dyadic Q ×ˢ dyadic V

/-- The smoothed outer range `1 ≤ q ≤ 5Q/2`, `1 ≤ m ≤ 5V/2` (support of `ψ(q/Q)ψ(m/V)`). -/
noncomputable def smoothPairs (Q V : ℝ) : Finset (ℕ × ℕ) :=
  Icc 1 ⌊5 * Q / 2⌋₊ ×ˢ Icc 1 ⌊5 * V / 2⌋₊

open Classical in
/-- `1_{v ≡ N (d)}`. -/
noncomputable def congInd (N v d : ℕ) : ℝ := if v ≡ N [MOD d] then 1 else 0

open Classical in
/-- `1_{(v,d)=1}/φ(d)`. -/
noncomputable def mainInd (v d : ℕ) : ℝ := (if v.Coprime d then 1 else 0) / (Nat.totient d : ℝ)

/-- The inner sum `X(q, m)`. -/
noncomputable def dispInner (N : ℕ) (U S R : ℝ) (α γ₂ γ₃ : ℕ → ℝ) (q m : ℕ) : ℝ :=
  ∑ sr ∈ innerPairs S R, γ₂ sr.1 * γ₃ sr.2 *
    ∑ n ∈ dyadic U, α n * (congInd N (n * m) (q * sr.1 * sr.2) - mainInd (n * m) (q * sr.1 * sr.2))

/-- The smooth outer weight `ψ(q/Q) ψ(m/V)`. -/
noncomputable def outerWeight (ψ : ℝ → ℝ) (Q V : ℝ) (qm : ℕ × ℕ) : ℝ :=
  ψ (qm.1 / Q) * ψ (qm.2 / V)

/-- The dispersion sum `Σ = ∑ ψ(q/Q) ψ(m/V) X(q,m)²`. -/
noncomputable def dispSum (ψ : ℝ → ℝ) (N : ℕ) (U V Q S R : ℝ) (α γ₂ γ₃ : ℕ → ℝ) : ℝ :=
  ∑ qm ∈ smoothPairs Q V, outerWeight ψ Q V qm * dispInner N U S R α γ₂ γ₃ qm.1 qm.2 ^ 2

/-- `∑_{m ∼ V} τ(m)^{2B}`. -/
noncomputable def betaMoment (V B : ℝ) : ℝ := ∑ m ∈ dyadic V, tau m ^ (2 * B)

/-- The outer Cauchy factor `#(dyadic Q) · ∑_{m∼V} τ(m)^{2B}`. -/
noncomputable def outerMoment (Q V B : ℝ) : ℝ := ((dyadic Q).card : ℝ) * betaMoment V B

/-- **Rearrangement** of the convolution with `(q, m)` outside. -/
theorem localConvolution_eq_outer (N : ℕ) (U V Q S R : ℝ) (α β γ₁ γ₂ γ₃ : ℕ → ℝ) :
    localConvolution N U V Q S R α β γ₁ γ₂ γ₃ =
      ∑ qm ∈ outerPairs Q V, (γ₁ qm.1 * β qm.2) * dispInner N U S R α γ₂ γ₃ qm.1 qm.2 := by
  unfold localConvolution dispInner outerPairs innerPairs congInd mainInd
  simp_rw [Finset.sum_product, Finset.mul_sum]
  refine Finset.sum_congr rfl fun q _ => ?_
  conv_rhs => rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun s _ => ?_
  conv_rhs => rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun r _ => ?_
  conv_rhs => rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun n _ => ?_
  refine Finset.sum_congr rfl fun m _ => ?_
  ring

/-- **Weighted Cauchy–Schwarz** with a weight that is `1` on the support and `≥ 0` on a
larger range. -/
theorem cauchy_open {ι : Type*} (M M' : Finset ι) (hM : M ⊆ M') (w b X : ι → ℝ)
    (hw0 : ∀ i ∈ M', 0 ≤ w i) (hw1 : ∀ i ∈ M, w i = 1) :
    (∑ i ∈ M, b i * X i) ^ 2 ≤ (∑ i ∈ M, b i ^ 2) * ∑ i ∈ M', w i * X i ^ 2 := by
  refine le_trans (Finset.sum_mul_sq_le_sq_mul_sq M b X)
    (mul_le_mul_of_nonneg_left ?_ (Finset.sum_nonneg fun i _ => sq_nonneg _))
  calc ∑ i ∈ M, X i ^ 2 = ∑ i ∈ M, w i * X i ^ 2 :=
        Finset.sum_congr rfl fun i hi => by rw [hw1 i hi, one_mul]
    _ ≤ ∑ i ∈ M', w i * X i ^ 2 :=
        Finset.sum_le_sum_of_subset_of_nonneg hM fun i hi _ =>
          mul_nonneg (hw0 i hi) (sq_nonneg _)

theorem mem_dyadic_bounds {Y : ℝ} {m : ℕ} (h : m ∈ dyadic Y) :
    0 < Y ∧ Y ≤ m ∧ (m : ℝ) < 2 * Y := by
  unfold dyadic at h
  rw [Finset.mem_Ico] at h
  have h1 : Y ≤ m := Nat.ceil_le.1 h.1
  have h2 : (m : ℝ) < 2 * Y := Nat.lt_ceil.1 h.2
  have h0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  exact ⟨by linarith, h1, h2⟩

theorem dyadic_subset_Icc (Y : ℝ) : dyadic Y ⊆ Icc 1 ⌊5 * Y / 2⌋₊ := by
  intro m hm
  obtain ⟨h0, h1, h2⟩ := mem_dyadic_bounds hm
  rw [Finset.mem_Icc]
  constructor
  · have : (0 : ℝ) < m := lt_of_lt_of_le h0 h1
    have : 0 < m := by exact_mod_cast this
    omega
  · exact Nat.le_floor (by linarith)

theorem psi_eq_one_of_mem_dyadic {ψ : ℝ → ℝ} (hψ : ∀ x, 1 ≤ x → x ≤ 2 → ψ x = 1)
    {Y : ℝ} {m : ℕ} (h : m ∈ dyadic Y) : ψ (m / Y) = 1 := by
  obtain ⟨h0, h1, h2⟩ := mem_dyadic_bounds h
  exact hψ _ ((le_div_iff₀ h0).2 (by linarith)) ((div_le_iff₀ h0).2 (by linarith))

theorem sq_le_tau_rpow {β : ℕ → ℝ} {B : ℝ} (hβ : ∀ m, |β m| ≤ tau m ^ B) (m : ℕ) :
    β m ^ 2 ≤ tau m ^ (2 * B) := by
  have ht : 0 ≤ tau m := Nat.cast_nonneg _
  have h1 : β m ^ 2 = |β m| ^ 2 := (sq_abs _).symm
  rw [h1, show 2 * B = B * (2 : ℕ) by push_cast; ring, Real.rpow_mul_natCast ht]
  exact pow_le_pow_left₀ (abs_nonneg _) (hβ m) 2

theorem dispSum_nonneg {ψ : ℝ → ℝ} (hψ0 : ∀ x, 0 ≤ ψ x) (N : ℕ) (U V Q S R : ℝ)
    (α γ₂ γ₃ : ℕ → ℝ) : 0 ≤ dispSum ψ N U V Q S R α γ₂ γ₃ :=
  Finset.sum_nonneg fun _ _ => mul_nonneg (mul_nonneg (hψ0 _) (hψ0 _)) (sq_nonneg _)

/-- **Step (1), proved: the first Cauchy inequality.** -/
theorem dispersion_cauchy {ψ : ℝ → ℝ} (hψ1 : ∀ x, 1 ≤ x → x ≤ 2 → ψ x = 1)
    (hψ0 : ∀ x, 0 ≤ ψ x) {B : ℝ} (N : ℕ) (U V Q S R : ℝ) (α β γ₁ γ₂ γ₃ : ℕ → ℝ)
    (hγ₁ : ∀ n, |γ₁ n| ≤ 1) (hβ : ∀ m, |β m| ≤ tau m ^ B) :
    localConvolution N U V Q S R α β γ₁ γ₂ γ₃ ^ 2 ≤
      outerMoment Q V B * dispSum ψ N U V Q S R α γ₂ γ₃ := by
  rw [localConvolution_eq_outer]
  have hsub : outerPairs Q V ⊆ smoothPairs Q V :=
    Finset.product_subset_product (dyadic_subset_Icc Q) (dyadic_subset_Icc V)
  refine le_trans (cauchy_open _ _ hsub (outerWeight ψ Q V) (fun qm => γ₁ qm.1 * β qm.2)
    (fun qm => dispInner N U S R α γ₂ γ₃ qm.1 qm.2)
    (fun i _ => mul_nonneg (hψ0 _) (hψ0 _)) ?_) ?_
  · intro qm hqm
    rw [outerPairs, Finset.mem_product] at hqm
    unfold outerWeight
    rw [psi_eq_one_of_mem_dyadic hψ1 hqm.1, psi_eq_one_of_mem_dyadic hψ1 hqm.2, one_mul]
  · refine mul_le_mul_of_nonneg_right ?_ (dispSum_nonneg hψ0 N U V Q S R α γ₂ γ₃)
    unfold outerPairs outerMoment betaMoment
    rw [Finset.sum_product, Finset.card_eq_sum_ones, Nat.cast_sum, Finset.sum_mul]
    refine Finset.sum_le_sum fun q _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun m _ => ?_
    have hg : γ₁ q ^ 2 ≤ 1 := by
      have := sq_abs (γ₁ q)
      nlinarith [abs_nonneg (γ₁ q), hγ₁ q]
    have hb := sq_le_tau_rpow hβ m
    have hb0 : 0 ≤ β m ^ 2 := sq_nonneg _
    rw [mul_pow]
    simp only [Nat.cast_one, one_mul]
    nlinarith

end GoldbachBelowTwo.Distribution.R2
