# GoldbachBelowTwo — Lean 4 formalization (v1)

Lean 4 formalization of *An explicit threshold for 1+1.70 in Goldbach's problem and a bound
for all even integers*. Lean 4.36.0 + Mathlib `fc4f59e5` (same pin as the `1+1` and `k2` projects).

```sh
cd lean
lake exe cache get          # or reuse a local Mathlib build
lake build
lake env lean AxiomsCheck.lean   # only propext, Classical.choice, Quot.sound
```

## Main theorems

| Lean | Statement | Paper |
|---|---|---|
| `signed_pointwise_pos` (`Main/SignedThresholdPos.lean`) | even `N ≥ E_7(14000)` ⇒ `D_{0.699998}(N) > (3439258/10^12)·H_N` | Thm 3.12 (1+1.70) |
| `all_even_ourProof` (`External/OurProof/Bridges.lean`) | even `N ≥ 4` ⇒ `D_{2499/2500}(N) > 0` | Thm 4.1 (all even, 1.9996) |
| `shift_two` (`Main/ShiftTwo.lean`) | infinitely many `p` with `p+2 = rq`, `r ≤ q^{0.72}` | Cor 5.2 variant (Wu 1.104 instead of Runbo Li 1.2759) |

The coarser entry points `signed_pointwise`, `signed_pointwise_fine` and `all_even` are kept.

## Style

* Every external or not-yet-formalized input is an explicit premise `structure` (no `axiom`).
* Heavy numerics follow the k2 mode: kernel-check (`decide +kernel`, never `native_decide`) the
  tightest block, keep the rest as reproducible certificates (`scripts/export_*.py`).
* GRH enters as `DirichletLNonvanishingRightOfHalf`, matching lsernau/grh-lean; Our-Proof's GRH
  class is derived from it (`OurProof.grh_of_nonvanishing`).
* Our-Proof's §2/§3 Lean (Lean 4.35) is used as a checked upstream; the sharpened §3
  (coefficient 0.0127) is in `upstream/ourproof-sharp/` as a patch that builds on their project.

## Layout

`Core/` definitions · `Arithmetic/` explicit bounds · `Certificates/` kernel-checked data ·
`Sieve/` large sieve, Selberg, linear (Rosser–Iwaniec/BJS) sieve, Buchstab functions ·
`Distribution/` §3.1–3.2 · `Lower170/`, `Upper170/` generic 1+1.70 row / pattern theorems ·
`Analytic/` §4 lemmas · `External/` premises (incl. `Spectral/`, `OurProof/`) · `Main/` theorems.

See `PREMISES.md` for the full premise list in three classes (literature, numeric certificate,
analytic step still to formalize).

Credits: sieve and explicit-formula code ported from Visio-Vanitas/buchstab-switching (k2);
EulerGamma and Our-Proof definitions from Our-Proof (with permission).
