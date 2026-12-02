# Lean 4 Formalization Handoff & Gap Ledger

**Branch**: `feat/lean-formalization` (against `main` @ `60d0d51`)  
**Toolchain**: Lean `4.36.0`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`  
**Verified snapshot**: 356 `.lean` files (~113.6k lines), `lake build` passes cleanly (18,958 jobs), and `lake env lean AxiomsCheck.lean` reports **only** `[propext, Classical.choice, Quot.sound]` across all 48 checked theorems. Zero `sorry`, zero `admit`, zero custom `axiom`, zero `native_decide`, zero `Float`, zero `unsafe`.

This document records exactly what is proved in the current PR, which upstream statement bugs were discovered, and every remaining formalization gap needed to discharge all remaining premises.

---

## 1. Completed & Verified in This PR

### 1.1 Main Theorem Assemblies & Certificate Kernel Checks
* **Theorem 3.12 (`1 + 1.70`)**: `signed_pointwise`, `signed_pointwise_fine`, `signed_pointwise_pos` (`Main/SignedThresholdPos.lean`), final margin `> 3439258 / 10^12 · H_N`, kernel-checked 190-row sum (`Certificates/Rows170.lean`), 15,629 positive pattern cost sum & 20 band-15 micro-subinterval charges (`Certificates/Pos170.lean`), signed weight `≤ 18`.
* **Theorem 4.1 (`all even, 1.9996`)**: `all_even`, `all_even_ourProof` (`External/OurProof/Bridges.lean`), GRH bridge (`grh_of_nonvanishing`), 6 Our-Proof object bridges, `e^γ` bounds, 1,904 cell comparisons, and 1,686 of 1,904 `v(z)` lower bounds kernel-checked.
* **Corollary 5.2 variant (`shift_two`)**: `Main/ShiftTwo.lean` (using Wu 2004's `1.104` and Wei's `3.27`).

### 1.2 Fully Discharged Analytic (Class-C) Components
* **Theorem 4.1 All-Even Exclusions (100% of Class-C closed)**:
  * `AllEvenExcl/LengthSums.lean`: `lenSum_le_of_dusart`, `lenSumW_le_of_dusart` — discharges `HalfLine.lean` (`halfline_exclusion`) and `Bridge.lean` (`bridge_exclusion`) from Dusart + Rosser–Schoenfeld (3.6).
  * `AllEvenExcl/FiniteCells.lean` + `FiniteCells/*`: `finiteCells_exclusion_of_rs36_leenosal` — discharges `exclusion` for all 1,902 ordinary finite cells.
  * `AllEvenExcl/SpecialCells.lean` + `SpecialCells/*`: `specialCells_selberg_of_lit` — discharges `selberg_square` for both special prime-input cells (`[228, 230]`, `[315, 320]`).
* **§3.1 Small-Modulus Rough Siegel–Walfisz (`RoughSWLemma`, 100% closed)**:
  * `Distribution/RoughSWProof/Perron/{PerronProof,ShiftProof,Complete}.lean`: `roughSWContourPremise_of_perron_shift` and `roughSWLemma_of_dirichletZeroTheorem` — full Perron contour + Borel–Carathéodory shift under GRH (`DirichletLNonvanishingRightOfHalf`).
* **§3.2 Euler-Product / Sieve Transfer (`TransferEulerDeepPremise`, 100% closed)**:
  * `Distribution/TransferEuler/Close/DeepTower.lean`: `scalarSlackPremise_deep` and `transferEulerDeepInputsPremise_of_mertens`.
* **WP-7 Truncation & Prime-Reciprocal Bounds (T5, T6, T10 — 100% closed)**:
  * `Distribution/WP57/T10.lean`: `twoFormSelbergDeep_of_dusart`.
  * `Distribution/WP57/T56.lean`: `recipPrimeSum_of_dusart` (T6) and `omegaIntervalErrorDeep_of_dusart` (T5) (with missing `0 < M` precondition fixed in `TruncationStatements.lean`).
* **§3.5 Excluded-Angle Counting (`angle_field_170`, 100% closed)**:
  * `Upper170/AngleSum/Final.lean`: `angle_field_170` proved directly from `DusartBounds`.
* **§3.4 Full 190-Row + `roughCount` Sieve Wiring**:
  * `Lower170/Wire/AllRows.lean` + `AllRows/*`: exhaustive `decide +kernel` classification of all 190 rows (`102 markedNeg + 76 markedPos + 8 table1 + 3 coarsePairPos + 1 roughDiff = 190`) + `roughCount`, reducing `Rows170Premises` to `MertensRSPremise` + per-class distribution (`remainder`) and integral-transfer (`mainTerm`) inputs.

### 1.3 Verified Partial Components (Substantial Sub-Libraries Compiled & Axiom-Clean)
* **R1b Spectral Mid-Frequency (`External/Spectral/R1b/`)**:
  * `DerivBound.lean` (`bumpDerivBound_ψ₁`), `PoissonTailProof.lean` (`poissonTailPerC_ψ₁`), `ZeroFreq.lean`.
  * `MidFreq/BesselBounds.lean`, `MidFreq/KloostermanRel.lean`, `MidFreq/Separation.lean` (with corrected `⌊8*C⌋₊` cutoff), `MidFreq/BesselODE.lean` (`besselJ_euler_ibp_sq`, `besselK_imag_euler_ibp_sq`, `eulerOp_ibp_sq`).
  * `MidFreq/BesselHoloMinus.lean`: 2 of 4 `BesselTransformBounds` proved (`holo_bound_proved`, `minus_reg_bound_proved`).
  * `MidFreq/RegularSpec.lean`: all three regular spectral bounds proved (`maass_regular_bound`, `holo_regular_bound`, `eis_regular_bound`).
  * `MidFreq/ExceptionalSpec.lean`: `maass_exceptional_bound` proved.
* **R2 Dispersion (`Distribution/R2/`)**:
  * Fixed two pre-Cauchy bugs in `Cauchy.lean` (keeping `q.Coprime N` in `smoothQ` and excluding `n * m = N` via `congIndNe`/`eqProdConv` before Cauchy–Schwarz), propagated cleanly across `Expand`, `MainTerms`, `KernelStep`, `Assembly`, `SmoothingMain`, `VarianceMain` while keeping `DispersionMajorantPremise` & `distLocal_of_spectral_R2` unchanged.
  * 3 of 4 fields of `R2Residual` completely proved: `smoothingMain_of_bump` (`SmoothingMain.lean`), `varianceMain_of_bump` (`VarianceMain.lean`), `crossMain_of_bump` (`CrossMain.lean`).
  * `KernelReduction/ShortAPDivisor.lean` and `KernelReduction/SmoothRough.lean` proved.
* **Transfer-PP (`Distribution/TransferPP/`)**:
  * `AtomBounds.lean` (`log_divD_le_E2_13000`, `log_deepF_le_E2_13008`, tower dominance bounds).
  * `BilinearLS.lean` (`bilinearError_le_conductor_sum`, `dyadic_ls_block_bound`, `highConductors_ls_bound`).
  * `BrunRough.lean` (`abs_multiples_apDisc_le`, `multiples_pos_sum_le`, `typeI_rough_bound`).
  * `CaseOneBox.lean` (`sum_disc_divK6_subset_le`, `typeI_hb_singleton_bound`, `typeII_bilinear_box_bound`).
* **Upper-170 Positive & Excluded Sieve (`Upper170/`)**:
  * `MicroUpper.lean`: `micro_upper_of_presieve`, `micro_upper_of_presieve_level`, `micro_upper_of_inputs`, `microCover_roughPairs`.
  * `ExcludedSieve.lean`: Chan 8-layer `OrderedUpperTree` combinatorics, `eAng170_le`, `familyRem_strictLarge_le_of_transferPP`, `excluded_upper_of_ordered_sieve`, `excludedSieveInputs_of_ordered_sieve`.
  * `RestUpperKernel.lean` + `RestUpperKernel/{Core,Shard0A,Shard0B,Shard0C,Shard1,Shard2}.lean`: pure-`Init` kernel-verified certificate proving `genAll_countP_pos : genAll.countP (fun l => decide (0 < unitsFastK l)) = 15629` and `mem_genAll` (without `native_decide` or Mathlib).

---

## 2. Unfixed Upstream Statement Bugs Discovered During Formalization

Three genuine bugs in existing `External/Spectral/` statement definitions were found during the R1b `MidFreq` proof work and intentionally left untouched in this harvest to avoid invalidating downstream `.olean` interfaces mid-wave. **Fix these three first before finishing R1b `MidFreq.lean`:**

1. **`lean/GoldbachBelowTwo/External/Spectral/Kloosterman.lean` (line 68)**:
   * `kloostermanInfOne z m n c` is currently defined as `e(n/z) * kloosterman (m * z) n c` (i.e. $S(mz, n; c)$).
   * For $\Gamma_0(z)$ with scaling matrix $\sigma_1 = \begin{pmatrix}\sqrt{z} & 0 \\ \sqrt{z} & 1/\sqrt{z}\end{pmatrix}$ (Drappeau Lemma 4.3), the cusp-pair Kloosterman sum $S_{\infty,1}(m, n; c\sqrt{z})$ is $e(n/z) \cdot S(m\bar{z}, n; c) = e(n/z) \cdot \text{poissonKl}\, n\, z\, c\, m$.
   * Concrete counterexample: at $z=2, c=5, m=1, n=1$, $S(2, 1; 5) < 0 \neq S(3, 1; 5) > 0$.
2. **`lean/GoldbachBelowTwo/External/Spectral/Kuznetsov.lean` (lines 140 & 150)**:
   * `HasSum (kuzGeomTerm ...) (∑' k, Hk k + ∑ d, ∫ s, Ed d s + ∑' j, M j)` lacks parentheses around `∑ d, ∫ s, Ed d s`.
   * Because `∫ s,` binds looser than `+` in Lean 4, this currently parses as `∑ d, ∫ s, (Ed d s + ∑' j, M j)`, pulling the Maass sum inside the Lebesgue integral over $\mathbb{R}$.
   * Fix: parenthesize `((∑' k, Hk k) + (∑ d, ∫ s, Ed d s) + (∑' j, M j))` (and similarly on line 150).
3. **`lean/GoldbachBelowTwo/External/Spectral/Kuznetsov.lean` (lines 176–189)**:
   * `SpectralData.regular_large_sieve` bounds `∫ s in (-T)..T, (4/π) * ‖∑ ... ρE‖²` without asserting local $L^2$ integrability of `ρE`.
   * Because Mathlib's Bochner integral evaluates to `0` on non-integrable functions, `EisLocalL2` is independent of `SpectralData` (countermodel: dummy cusp with $s^{-3/4}\mathbf{1}_{(0,1]}$).
   * Fix: add `ρE_localL2 : ∀ d 𝔠 m T, 0 ≤ T → MemLp (ρE d 𝔠 m) 2 (volume.restrict (Set.Icc (-T) T))` to `SpectralData`.

---

## 3. Remaining Formalization Gaps

### 3.1 Class-C: Remaining Analytic Steps

| # | Area / Target Premise | What Is Done | Exact Remaining Gap |
|---|---|---|---|
| **C1** | **R1b `SpectralToKernelPremise`** (`External/Spectral/R1b/`) | `DerivBound`, `PoissonTailProof`, `ZeroFreq`, `Separation`, `BesselODE`, `BesselHoloMinus` (`holo_bound`, `minus_reg_bound`), `RegularSpec`, `ExceptionalSpec` | 1. Fix the 3 upstream bugs in §2.<br>2. Finish remaining 2/4 `BesselTransformBounds`: `plus_reg_bound` & `plus_exc_bound` (Bessel $J$-transform via Poisson / Euler-IBP).<br>3. Assemble `MidFreq.lean` + `Complete.lean` to construct `SpectralToKernelPremise`. |
| **C2** | **R2 `DispersionMajorantPremise`** (`Distribution/R2/`) | Pre-Cauchy fixes (`Cauchy`..`Assembly`), `SmoothingMain`, `VarianceMain`, `CrossMain` (3/4 `R2Residual` fields), `ShortAPDivisor`, `SmoothRough` | 1. Prove the 4th `R2Residual` field `KernelReductionPremise` (bump Fourier decay, coprime coloring, divisor multiplicity, Poisson summation + reciprocity).<br>2. Assemble `Distribution/R2/Complete.lean` combining all 4 `R2Residual` fields to discharge `DispersionMajorantPremise` / `DistLocalPremise`. |
| **C3** | **`TransferPPDeepPremise`** (`Distribution/TransferPP/`) | `AtomBounds`, `BilinearLS`, `BrunRough`, `CaseOneBox`, plus upstream `RoughSWLemma`, `WP57/HeathBrown`, `WP57/T56`, `Elementary.lean` | 1. Final assembly (`Distribution/TransferPP/Complete.lean`) connecting `CaseOneBox` + `BrunRough` + `BilinearLS` + `AtomBounds` + `RoughSWLemma` + `DistLocalPremise` + `WP57/HeathBrown` + `WP57/T56`.<br>2. Audit whether `BSLemma3Premise` (pointwise $\sqrt{x}\log x$ bound) is still required once `RoughSWLemma` + `BilinearLS` are wired, or discharge it from `DirichletLNonvanishingRightOfHalf`. |
| **C4** | **`Pos170Premises.rest_upper`** (`Upper170/`) | Pure-`Init` kernel certificate `RestUpperKernel` proving `genAll_countP_pos = 15629` and `mem_genAll` | Prove the bridge `RestUpper/Bridge.lean` equating `unitsFastK` to `patternUnits` (`coeffF_pair_eq` & `coeffF_triple_eq` — note: avoid slow `isDefEq` on rational expressions in `coeffF_triple_eq`), verify `ValidA`/`ValidB` matching `posPats.map PosPat.b` against `genAll.filter (0 < unitsFastK ·)`, and assemble `RestUpper.lean` (square-divisor exception bound). |
| **C5** | **`1 + 1.70` Physical Sieve & Top-Level Wiring** (`Lower170/`, `Upper170/`) | `AllRows.lean` (190 rows + `roughCount` structural reduction), `MicroUpper.lean`, `ExcludedSieve.lean`, `PatternUpper.lean`, `AngleSum/Final.lean` | 1. **`Pos170Premises.pattern_upper`**: instantiate `PatternUpper.lean` across all 15,629 positive patterns using `TransferPPStatement` + per-pattern `(Kc, mass)` replay.<br>2. **`Pos170Premises.micro_upper`**: instantiate `micro_upper_of_presieve` (`MicroUpper.lean`) for the 20 band-15 subintervals using `TransferPPStatement` + `MertensRSPremise`.<br>3. **`excluded_upper_angle`**: instantiate `excluded_upper_of_ordered_sieve` (`ExcludedSieve.lean`) with Chan's concrete 8-layer `OrderedExcludedSieve` density table + `TransferPPStatement`.<br>4. **`Rows170Premises` discharge**: wire `AllRows.lean`'s per-class `remainder` fields to `TransferPPStatement` and `mainTerm` fields to `TransferEulerStatement` + integral enclosures. |

### 3.2 Class-B: Numerical Certificates (Outside Kernel / Script-Checked)

| Theorem | Kernel-Verified in Lean | Remaining Numerical Certificate Gap |
|---|---|---|
| **Theorem 4.1 (`all_even_ourProof`)** | 1,904 cell inequalities; 1,686 of 1,904 `v(z)` lower bounds; `(ae:den)` closed-form lower bound | `v_band`: 218 cells with $\log z \in [12.875, 18]$; `den_table`: 16 table entries of $G_*(n)$ for $n \le 1.5\cdot 10^6$. |
| **Theorem 3.12 (`signed_pointwise_pos`)** | 190-row sum `= R`; 15,629 positive cost sum `= positiveCost`; 20 micro charges `= microCharge`; `genAll` positive count `= 15629` | 190-row multiple-integral enclosures `encRow`, `encRough`; 15,629 per-pattern `(Kc, mass)` replay data. |

### 3.3 Class-A: External Literature Premises (Intended External Hypotheses)

All external literature results enter explicitly via premise structures (no `axiom`):
* `DirichletLNonvanishingRightOfHalf` (GRH, matching `lsernau/grh-lean`).
* `goldbach_verified` (Oliveira e Silva–Herzog–Pardi 2014, up to $4\cdot 10^{18}$).
* `wu_lower` (`1.104`, Wu 2004 Thm 4) & `wei_upper` (`3.27`, Wei) for `shift_two`.
* `WeilKloostermanBound` & `SpectralData` (Kuznetsov, Kim–Sarnak $7/64$, Deligne, spectral large sieve; Drappeau Lemmas 4.3–4.5 — subject to §2 fixes).
* **Audit needed**: `DusartBounds`, `DusartMertensPremise`, `DusartThetaPremise`, `RosserSchoenfeld`, `LeeNosal` — per `PREMISES.md`, Dusart (2018) numerical constants in Lean should be line-by-line audited against the published paper.
* `AllEvenCellPremises`: Li–Shen per-cell lower bounds (`avail_lower`, `bridge_lower`) and `OurProofPremises` (`section_two`, `section_three_sharp` checked separately in Lean 4.35 under `upstream/ourproof-sharp/`).

---

## 4. Verification & Build Commands

```sh
cd lean
lake build
lake env lean AxiomsCheck.lean
```

Recommended next order of attack when resuming:
1. Apply the 3 upstream fixes in `External/Spectral/{Kloosterman,Kuznetsov}.lean` (§2).
2. Finish `Upper170/RestUpper` (§3.1 C4 — closest to 100% completion).
3. Close R1b `MidFreq` (§3.1 C1) and R2 `KernelReduction` (§3.1 C2) to obtain `DistLocalPremise`.
4. Assemble `TransferPP/Complete.lean` (§3.1 C3), then wire `Rows170Premises` and `Pos170Premises` (§3.1 C5).
