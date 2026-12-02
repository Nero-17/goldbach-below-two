import GoldbachBelowTwo.Distribution.R2.KernelStep

/-!
# R2, step 6: assembly to `ChanMajorant` (proved)

`dispersionMajorant_of_residual : R2Residual → DispersionMajorantPremise`.

For each admissible instance: `conv² ≤ outerMoment · Σ` (step 1), `Σ = S_cong - 2S_cross + S_main`
and main-term cancellation (step 2), the four residual error bounds (steps 3–4), each of the form
`outerMoment·|err| ≤ (x L^{-A})² ∑ τ(t)`. Hence `conv² ≤ (x L^{-A})² ∑ τ(t)` over the merged list
(cross-term list scaled by `2`), and `|conv| ≤ x L^{-A} ∑ √τ(t)`; `√τ` is again a valid monomial
(`monoHalf`: all exponents halved, `C ↦ √C`).
-/

open Finset Real

namespace GoldbachBelowTwo.Distribution.R2

open GoldbachBelowTwo.Distribution GoldbachBelowTwo.Distribution.SpectralSplit
  GoldbachBelowTwo.Spectral

/-- `√τ`: halve every exponent, `C ↦ √C`. -/
noncomputable def monoHalf (τ : MonoTerm) : MonoTerm :=
  ⟨Real.sqrt τ.C, τ.b₁ / 2, τ.b₃ / 2, τ.d / 2, τ.a₁ / 2, τ.g / 2, τ.j₂ / 2⟩

/-- `c·τ`. -/
noncomputable def monoScale (c : ℝ) (τ : MonoTerm) : MonoTerm :=
  ⟨c * τ.C, τ.b₁, τ.b₃, τ.d, τ.a₁, τ.g, τ.j₂⟩

theorem monoHalf_eval (τ : MonoTerm) (hC : 0 ≤ τ.C) (t : ℝ) :
    (monoHalf τ).eval t = Real.sqrt (τ.eval t) := by
  unfold monoHalf MonoTerm.eval monomial
  have hX : ∀ X : ℝ, Real.sqrt (Real.exp X) = Real.exp (X / 2) := fun X => by
    rw [show Real.exp X = Real.exp (X / 2) * Real.exp (X / 2) by rw [← Real.exp_add, add_halves]]
    exact Real.sqrt_mul_self (Real.exp_pos _).le
  rw [Real.sqrt_mul hC, hX]
  congr 2
  ring

theorem monoScale_eval (c : ℝ) (τ : MonoTerm) (t : ℝ) :
    (monoScale c τ).eval t = c * τ.eval t := by
  unfold monoScale MonoTerm.eval monomial
  ring

theorem mono_eval_pos {τ : MonoTerm} (h : τ.Valid) (t : ℝ) : 0 < τ.eval t := by
  unfold MonoTerm.eval monomial
  exact mul_pos h.1 (Real.exp_pos _)

theorem valid_half {τ : MonoTerm} (h : τ.Valid) : (monoHalf τ).Valid := by
  obtain ⟨hC, hb₃, hd, ha, hg, hj, hcase⟩ := h
  unfold monoHalf
  refine ⟨Real.sqrt_pos.2 hC, by simp only; linarith, by simp only; linarith,
    by simp only; linarith, by simp only; linarith, by simp only; linarith, ?_⟩
  simp only
  rcases hcase with h | ⟨h1, h2⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
  · left; linarith
  · right; left; exact ⟨by linarith, by rw [h2]; norm_num⟩
  · right; right; left; exact ⟨by linarith, by rw [h2]; norm_num, by rw [h3]; norm_num⟩
  · right; right; right; exact ⟨by linarith, by rw [h2]; norm_num, by rw [h3]; norm_num⟩

theorem valid_scale {τ : MonoTerm} (h : τ.Valid) {c : ℝ} (hc : 0 < c) :
    (monoScale c τ).Valid := by
  obtain ⟨hC, rest⟩ := h
  exact ⟨mul_pos hc hC, rest⟩

theorem sqrt_list_sum_le (L : List ℝ) (h : ∀ a ∈ L, 0 ≤ a) :
    Real.sqrt L.sum ≤ (L.map Real.sqrt).sum := by
  induction L with
  | nil => simp
  | cons a L ih =>
    simp only [List.sum_cons, List.map_cons]
    have ha : 0 ≤ a := h a (by simp)
    have hL : 0 ≤ L.sum := List.sum_nonneg (fun b hb => h b (List.mem_cons_of_mem _ hb))
    have ih' := ih (fun b hb => h b (List.mem_cons_of_mem _ hb))
    have h2 : Real.sqrt (a + L.sum) ≤ Real.sqrt a + Real.sqrt L.sum := by
      rw [Real.sqrt_le_iff]
      refine ⟨by positivity, ?_⟩
      have e1 := Real.sq_sqrt ha
      have e2 := Real.sq_sqrt hL
      have := mul_nonneg (Real.sqrt_nonneg a) (Real.sqrt_nonneg L.sum)
      nlinarith
    linarith

/-- **The residual of R2 after the proved steps (1), (2), (5), (6).** -/
def R2Residual : Prop :=
  ∀ ψ, Bump ψ → SmoothingMainPremise ψ ∧ CrossMainPremise ψ ∧ VarianceMainPremise ψ ∧
    KernelReductionPremise ψ

theorem sum_eval_nonneg {L : List MonoTerm} (hL : ∀ τ ∈ L, τ.Valid) (t : ℝ) :
    0 ≤ (L.map (fun τ => τ.eval t)).sum :=
  List.sum_nonneg (fun a ha => by
    obtain ⟨τ, hτ, rfl⟩ := List.mem_map.1 ha
    exact (mono_eval_pos (hL τ hτ) t).le)

/-- **Step (6), proved.** -/
theorem dispersionMajorant_of_residual (hR : R2Residual) : DispersionMajorantPremise := by
  intro hC σ κ c₀ A B hσ hσ1 hκ hκσ hc₀ hc₀1 hA hB
  obtain ⟨ψ, hψ, hK⟩ := hC.kernel
  obtain ⟨h1, h2, h3, h4⟩ := hR ψ hψ
  have hP : AdmissibleParams σ κ c₀ A B := ⟨hσ, hσ1, hκ, hκσ, hc₀, hc₀1, hA, hB⟩
  obtain ⟨L₁, t₁, v₁, b₁⟩ := h1 σ κ c₀ A B hP
  obtain ⟨L₂, t₂, v₂, b₂⟩ := h2 σ κ c₀ A B hP
  obtain ⟨L₃, t₃, v₃, b₃⟩ := h3 σ κ c₀ A B hP
  obtain ⟨L₄, t₄, v₄, b₄⟩ := h4 hK hC.weil σ κ c₀ A B hP
  set Lall : List MonoTerm := L₁ ++ L₂.map (monoScale 2) ++ L₃ ++ L₄ with hLall
  have vall : ∀ τ ∈ Lall, τ.Valid := by
    intro τ hτ
    simp only [hLall, List.mem_append, List.mem_map] at hτ
    rcases hτ with ((h | ⟨τ', h', rfl⟩) | h) | h
    · exact v₁ τ h
    · exact valid_scale (v₂ τ' h') (by norm_num)
    · exact v₃ τ h
    · exact v₄ τ h
  refine ⟨{ terms := Lall.map monoHalf
            valid := ?_
            tbase := max (max t₁ t₂) (max t₃ t₄)
            bound := ?_ }⟩
  · intro τ hτ
    obtain ⟨τ', h', rfl⟩ := List.mem_map.1 hτ
    exact valid_half (vall τ' h')
  · intro N x U V Q S R α β γ₁ γ₂ γ₃ hRng ht hx hS
    set t := Real.log (Real.log x)
    have e₁ := b₁ N x U V Q S R α β γ₁ γ₂ γ₃ hRng (by
      exact le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) ht) hx hS
    have e₂ := b₂ N x U V Q S R α β γ₁ γ₂ γ₃ hRng (by
      exact le_trans (le_trans (le_max_right _ _) (le_max_left _ _)) ht) hx hS
    have e₃ := b₃ N x U V Q S R α β γ₁ γ₂ γ₃ hRng (by
      exact le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) ht) hx hS
    have e₄ := b₄ N x U V Q S R α β γ₁ γ₂ γ₃ hRng (by
      exact le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) ht) hx hS
    simp only at e₁ e₂ e₃ e₄
    set E := (x * Real.log x ^ (-A)) ^ 2
    set W := outerMoment Q V B
    have hW : 0 ≤ W := by
      unfold W outerMoment betaMoment
      exact mul_nonneg (Nat.cast_nonneg _)
        (Finset.sum_nonneg fun m _ => Real.rpow_nonneg (Nat.cast_nonneg _) _)
    have hc := dispersion_cauchy hψ.one_on hψ.nonneg (B := B) N U V Q S R α β γ₁ γ₂ γ₃
      hS.γ₁_bound hS.β_bound
    have hd := dispSum_le_of_mainTerms ψ N U V Q S R α γ₂ γ₃ (S3zero ψ U V Q S R α γ₂ γ₃)
      (Mgram ψ U V Q S R α γ₂ γ₃)
    have hsum : (Lall.map (fun τ => τ.eval t)).sum =
        (L₁.map (fun τ => τ.eval t)).sum + 2 * (L₂.map (fun τ => τ.eval t)).sum +
          (L₃.map (fun τ => τ.eval t)).sum + (L₄.map (fun τ => τ.eval t)).sum := by
      simp only [hLall, List.map_append, List.sum_append, List.map_map]
      have : (L₂.map ((fun τ => τ.eval t) ∘ monoScale 2)).sum =
          2 * (L₂.map (fun τ => τ.eval t)).sum := by
        rw [← List.sum_map_mul_left]
        congr 1
        apply List.map_congr_left
        intro τ _
        exact monoScale_eval 2 τ t
      rw [this]
    have hsq : localConvolution N U V Q S R α β γ₁ γ₂ γ₃ ^ 2 ≤
        E * (Lall.map (fun τ => τ.eval t)).sum := by
      rw [hsum]
      have hab := abs_sub_comm (S3zero ψ U V Q S R α γ₂ γ₃) (Mgram ψ U V Q S R α γ₂ γ₃)
      calc _ ≤ W * dispSum ψ N U V Q S R α γ₂ γ₃ := hc
        _ ≤ W * (|Scong ψ N U V Q S R α γ₂ γ₃ - S3zero ψ U V Q S R α γ₂ γ₃| +
              |S3zero ψ U V Q S R α γ₂ γ₃ - Mgram ψ U V Q S R α γ₂ γ₃| +
              2 * |Scross ψ N U V Q S R α γ₂ γ₃ - Mgram ψ U V Q S R α γ₂ γ₃| +
              |Smain ψ U V Q S R α γ₂ γ₃ - Mgram ψ U V Q S R α γ₂ γ₃|) :=
            mul_le_mul_of_nonneg_left hd hW
        _ ≤ _ := by nlinarith
    have hxL : 0 ≤ x * Real.log x ^ (-A) := by
      have : 0 < Real.log x := Real.log_pos hx
      positivity
    have hall0 : ∀ a ∈ Lall.map (fun τ => τ.eval t), 0 ≤ a := fun a ha => by
      obtain ⟨τ, hτ, rfl⟩ := List.mem_map.1 ha
      exact (mono_eval_pos (vall τ hτ) t).le
    calc |localConvolution N U V Q S R α β γ₁ γ₂ γ₃|
        ≤ Real.sqrt (E * (Lall.map (fun τ => τ.eval t)).sum) := Real.abs_le_sqrt hsq
      _ = (x * Real.log x ^ (-A)) * Real.sqrt (Lall.map (fun τ => τ.eval t)).sum := by
          rw [Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq hxL]
      _ ≤ (x * Real.log x ^ (-A)) * ((Lall.map (fun τ => τ.eval t)).map Real.sqrt).sum :=
          mul_le_mul_of_nonneg_left (sqrt_list_sum_le _ hall0) hxL
      _ = x * Real.log x ^ (-A) * ((Lall.map monoHalf).map (fun τ => τ.eval t)).sum := by
          congr 1
          simp only [List.map_map]
          congr 1
          apply List.map_congr_left
          intro τ hτ
          simp only [Function.comp]
          exact (monoHalf_eval τ (vall τ hτ).1.le t).symm

/-- **R2 discharged to its residual:** with R1, `DistLocalPremise` follows from the
automorphic premises, `SpectralToKernelPremise` and `R2Residual`. -/
theorem distLocal_of_spectral_R2 (hS : SpectralPremises) (h1 : SpectralToKernelPremise)
    (h2 : R2Residual) : DistLocalPremise :=
  distLocal_of_spectral hS h1 (dispersionMajorant_of_residual h2)

end GoldbachBelowTwo.Distribution.R2
