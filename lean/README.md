# GoldbachBelowTwo — Lean 4 formalization

Lean 4.36.0 + Mathlib `fc4f59e5` (same pin as the `1+1` and `k2` projects).

```sh
cd lean
lake exe cache get   # or reuse a local Mathlib build
lake build
lake env lean AxiomsCheck.lean   # propext, Classical.choice, Quot.sound only
```

Main theorems (`GoldbachBelowTwo/Main/`):

| Lean | Paper |
|---|---|
| `signed_pointwise (P : SignedSievePremises)` : even `N ≥ E_7(14000)` ⇒ `D_{0.699998}(N) > (3439258/10^12) H_N` | Thm 3.12 |
| `all_even (P : AllEvenPremises)` : even `N ≥ 4` ⇒ `D_{2499/2500}(N) > 0` | Thm 4.1 |
| `shift_two (P : ShiftTwoPremises)` : infinitely many primes `p` with `p+2 = rq`, `r ≤ q^{0.72}` | Cor 5.2 variant (Wu 1.104 instead of Runbo Li 1.2759) |

Analytic and external inputs are explicit premise structures in `External/Premises.lean`
(no `axiom`); everything else — definitions, the splitting identity, `C_2 ≥ 1/2`, the
log/exp enclosures and the final comparison with margin ≈ 5·10⁻¹³ — is proved in Lean.
See `PREMISES.md` for the premise list and the elimination roadmap.
