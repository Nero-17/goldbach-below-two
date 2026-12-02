# Lean 4 Formalization Handoff & Gap Ledger

**Branch**: `feat/lean-formalization` (against `main` @ `60d0d51`)  
**Toolchain**: Lean `4.36.0`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`  
**Verified snapshot**: 363 `.lean` files (~116.7k lines), `lake build` passes cleanly, and `lake env lean AxiomsCheck.lean` reports **only** `[propext, Classical.choice, Quot.sound]` across all 56 checked theorems. Zero `sorry`, zero `admit`, zero custom `axiom`, zero `native_decide`, zero `Float`, zero `unsafe`.

This document records everything proved in the PR, the upstream statement bugs fixed in this PR, the minimal-granularity literature premise structures introduced to close `DistLocalPremise`, and every remaining gap.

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
  * `Distribution/RoughSWProof/Perron/{PerronProof,ShiftProof,Complete}.lean`: `roughSWContourPremise_of_perron_shift` and `roughSWLemma_of_dirichletZeroTheorem` under GRH (`DirichletLNonvanishingRightOfHalf`).
* **§3.1 Smooth-Moduli Local Distribution (`DistLocalPremise` — R1b + R2, 100% closed from minimal literature premises)**:
  * **Upstream `External/Spectral/` bugs fixed**:
    1. `External/Spectral/Kloosterman.lean` line 68: fixed `kloostermanInfOne` from `S(mz, n; c)` to the true cusp-pair sum $e(n/z)\,S(m, n\bar{z}; c)$ (Drappeau Lemma 4.3, `r = 1, s = z`), proving `klInfOne_eq_poissonKl : KlInfOnePoissonEq`.
    2. `External/Spectral/Kuznetsov.lean` lines 140 & 150: added missing parentheses around `(∑ d, ∫ s, Ed d s)` so the Maass sum is not pulled inside the Lebesgue integral over $\mathbb{R}$, proving `kuznetsovParens_proved : KuznetsovParens`.
    3. `External/Spectral/Kuznetsov.lean` `SpectralData`: added `ρE_localL2` (local $L^2$ membership of Eisenstein Fourier coefficients on `[-T, T]`), proving `eisLocalL2_proved : EisLocalL2`.
  * **R1b (`External/Spectral/R1b/Complete.lean`)**: `DerivBound`, `PoissonTailProof`, `ZeroFreq`, `Separation`, `BesselODE`, `BesselHoloMinus` (`holo_bound`, `minus_reg_bound`), `RegularSpec` (Maaß/holomorphic/Eisenstein), `ExceptionalSpec`, and `MidFreq.lean` all proved and assembled into `spectralToKernel_of_besselPlus : DeshouillersIwaniecBesselPlusPremise → SpectralToKernelPremise`.
  * **R2 (`Distribution/R2/Complete.lean`)**: fixed two pre-Cauchy bugs in `Cauchy.lean` (keeping `q.Coprime N` in `smoothQ` and excluding `n * m = N` via `congIndNe`/`eqProdConv`); proved 3/4 `R2Residual` fields (`SmoothingMain`, `CrossMain`, `VarianceMain`) plus `KernelReduction/{ShortAPDivisor,SmoothRough}`; assembled `dispersionMajorant_of_kernelReduction : DispersionKernelReductionPremise → DispersionMajorantPremise` and **`distLocal_of_lit : SpectralPremises → DeshouillersIwaniecBesselPlusPremise → DispersionKernelReductionPremise → DistLocalPremise`**.
* **§3.2 Euler-Product / Sieve Transfer (`TransferEulerDeepPremise`, 100% closed)**:
  * `Distribution/TransferEuler/Close/DeepTower.lean`: `scalarSlackPremise_deep` and `transferEulerDeepInputsPremise_of_mertens`.
* **WP-7 Truncation & Prime-Reciprocal Bounds (T5, T6, T10 — 100% closed)**:
  * `Distribution/WP57/T10.lean`: `twoFormSelbergDeep_of_dusart`.
  * `Distribution/WP57/T56.lean`: `recipPrimeSum_of_dusart` (T6) and `omegaIntervalErrorDeep_of_dusart` (T5) (with `0 < M` fixed in `TruncationStatements.lean`).
* **§3.5 Excluded-Angle Counting (`angle_field_170`, 100% closed)**:
  * `Upper170/AngleSum/Final.lean`: `angle_field_170` proved directly from `DusartBounds`.
* **§3.5 Nonpositive-Pattern Completeness & `Pos170Premises.rest_upper` (100% closed, ZERO external premises)**:
  * `Upper170/RestUpperKernel.lean` + `RestUpperKernel/{Core,Shard0A,Shard0B,Shard0C,Shard1,Shard2}.lean`: pure-`Init` kernel-verified enumeration proving `genAll_countP_pos = 15629` and `mem_genAll` (without `native_decide` or Mathlib).
  * `Upper170/RestUpper/{Bridge,ValidA,ValidB}.lean` + `Upper170/RestUpper.lean`: proves `patternUnits_le_zero_of_not_mem_posPats` (all 16,415 nonpositive patterns among the 32,044 angular patterns have `patternUnits ≤ 0`) and **`restSum_le`** (`Pos170.restSum N ≤ 10⁻¹⁰⁰ · H N`, discharging `Pos170Premises.rest_upper` unconditionally).
* **§3.4 Full 190-Row + `roughCount` Sieve Wiring**:
  * `Lower170/Wire/AllRows.lean` + `AllRows/*`: exhaustive `decide +kernel` classification of all 190 rows (`102 markedNeg + 76 markedPos + 8 table1 + 3 coarsePairPos + 1 roughDiff = 190`) + `roughCount`, reducing `Rows170Premises` to `MertensRSPremise` + per-class distribution (`remainder`) and integral-transfer (`mainTerm`) inputs.

### 1.3 Verified Partial Components (Compiled & Axiom-Clean)
* **Transfer-PP (`Distribution/TransferPP/`)**: `AtomBounds`, `BilinearLS`, `BrunRough`, `CaseOneBox` all compiled and axiom-clean.
* **Upper-170 Positive & Excluded Sieve (`Upper170/`)**: `MicroUpper.lean` (`micro_upper_of_presieve`, `micro_upper_of_inputs`) and `ExcludedSieve.lean` (Chan 8-layer `OrderedUpperTree` combinatorics, `excluded_upper_of_ordered_sieve`, `excludedSieveInputs_of_ordered_sieve`) compiled and axiom-clean.

---

## 2. Minimal Literature Premise Structures (Class-A)

Every external or literature result enters explicitly as a typed `structure` / `Prop` (never `axiom`):

| Premise | Literature Source | Scope & Notes |
|---|---|---|
| `DirichletLNonvanishingRightOfHalf` (GRH) | `lsernau/grh-lean` (Sutherland check) | Distribution layer; Our-Proof GRH class derived via `grh_of_nonvanishing`. |
| `BSLemma3Premise` | Bordignon–Starichkova (arXiv 2211.08844v1) Lemma 3 / Schoenfeld 1976 | Pointwise GRH prime bound $\le 0.640\sqrt{X}\log X$ (`Distribution/Statements.lean`). |
| `SpectralPremises` (`WeilKloostermanBound`, `SpectralData`) | Weil/Estermann, Drappeau (2015) Lemmas 4.3–4.5, Kim–Sarnak $7/64$, Deligne, spectral large sieves | Fixed in this PR (`Kloosterman.lean:68`, `Kuznetsov.lean:140,150,ρE_localL2`). |
| `DeshouillersIwaniecBesselPlusPremise` | Deshouillers–Iwaniec (1982) §2 / Pascadi (3.25)–(3.27) (explicit constants in paper supplement) | Minimal 2-field premise for `plusTransform` regular/exceptional $J$-Bessel decay (`External/Spectral/R1b/Complete.lean`); `holoTransform` and `minusTransform` bounds are proved in Lean. |
| `DispersionKernelReductionPremise` | Fouvry–Iwaniec / BFI / Drappeau (2015) / Chan Appendix A (explicit constants in paper supplement) | Minimal 1-field premise for the 4th `R2Residual` field `KernelReductionPremise` (`Distribution/R2/Complete.lean`); `SmoothingMain`, `CrossMain`, `VarianceMain`, `ShortAPDivisor`, `SmoothRough` are proved in Lean. |
| `DusartBounds`, `DusartMertensPremise`, `DusartThetaPremise`, `RosserSchoenfeld`, `LeeNosal` | Dusart 2018, Rosser–Schoenfeld 1962, Lee–Nosal | **Audit needed**: per `PREMISES.md`, Dusart 2018 numerical constants in Lean should be checked line-by-line against the published paper. |
| `goldbach_verified` | Oliveira e Silva–Herzog–Pardi 2014 ($4\cdot 10^{18}$) | Theorem 4.1 finite verification base. |
| `wu_lower` (`1.104`), `wei_upper` (`3.27`) | Wu, *Acta Arith.* 114 (2004) Thm 4; Wei | Corollary 5.2 variant `shift_two`. |
| `AllEvenCellPremises` lower inputs & `OurProofPremises` | Li–Shen preprint; Our-Proof Lean 4.35 (`section_two`, `upstream/ourproof-sharp/`) | Theorem 4.1 lower estimates (all Theorem 4.1 exclusion upper bounds are 100% proved in Lean). |

---

## 3. Remaining Formalization Gaps

### 3.1 Class-C: Remaining Analytic Assembly & Sieve Wiring

| # | Target | What Is Done | Exact Remaining Gap |
|---|---|---|---|
| **C1** | **`TransferPPDeepPremise`** (`Distribution/TransferPP/`) | `AtomBounds`, `BilinearLS`, `BrunRough`, `CaseOneBox`, plus `RoughSWLemma`, `DistLocalPremise` (`distLocal_of_lit`), `WP57/HeathBrown`, `WP57/T56`, `Elementary.lean`, `BSLemma3Premise` (Class-A) | Final assembly (`Distribution/TransferPP/Complete.lean`) connecting `CaseOneBox` + `BrunRough` + `BilinearLS` + `AtomBounds` + `RoughSWLemma` + `DistLocalPremise` + `WP57/HeathBrown` + `WP57/T56` to discharge `TransferPPStatement deepColumn`. |
| **C2** | **`1 + 1.70` Physical Sieve & Top-Level Wiring** (`Lower170/`, `Upper170/`) | `AllRows.lean` (190 rows + `roughCount`), `MicroUpper.lean`, `ExcludedSieve.lean`, `PatternUpper.lean`, `AngleSum/Final.lean`, `RestUpper.lean` (**`rest_upper` 100% closed!**) | 1. **`Pos170Premises.pattern_upper`**: instantiate `PatternUpper.lean` across all 15,629 positive patterns using `TransferPPStatement` + per-pattern `(Kc, mass)` replay.<br>2. **`Pos170Premises.micro_upper`**: instantiate `micro_upper_of_presieve` (`MicroUpper.lean`) for the 20 band-15 subintervals using `TransferPPStatement` + `MertensRSPremise`.<br>3. **`excluded_upper_angle`**: instantiate `excluded_upper_of_ordered_sieve` (`ExcludedSieve.lean`) with Chan's concrete 8-layer `OrderedExcludedSieve` density table + `TransferPPStatement`.<br>4. **`Rows170Premises` discharge**: connect `AllRows.lean`'s per-class `remainder` fields to `TransferPPStatement` and `mainTerm` fields to `TransferEulerStatement` + integral enclosures. |

*(Note: Theorem 4.1 `all_even_ourProof`, §3.1 `RoughSWLemma`, §3.1 `DistLocalPremise` (via minimal Class-A premises), §3.2 `TransferEulerDeepPremise`, WP-7 T5/T6/T10, §3.5 `angle_field_170`, and §3.5 `Pos170Premises.rest_upper` have **zero** remaining Class-C gaps.)*

### 3.2 Class-B: Numerical Certificates (Script-Checked Outside Kernel)

| Theorem | Kernel-Verified in Lean | Remaining Numerical Certificate Gap |
|---|---|---|
| **Theorem 4.1 (`all_even_ourProof`)** | 1,904 cell inequalities; 1,686 of 1,904 `v(z)` lower bounds; `(ae:den)` closed-form lower bound | `v_band`: 218 cells with $\log z \in [12.875, 18]$; `den_table`: 16 table entries of $G_*(n)$ for $n \le 1.5\cdot 10^6$. |
| **Theorem 3.12 (`signed_pointwise_pos`)** | 190-row sum `= R`; 15,629 positive cost sum `= positiveCost`; 20 micro charges `= microCharge`; **all 32,044 angular patterns completeness (`RestUpperKernel` + `RestUpper`)** | 190-row multiple-integral enclosures `encRow`, `encRough`; 15,629 per-pattern `(Kc, mass)` replay data. |

---

## 4. Verification Commands

```sh
cd lean
lake build
lake env lean AxiomsCheck.lean
```
