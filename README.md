# The $1+\alpha$ Goldbach conjecture for $\alpha<2$

**All even integers and an explicit threshold**  
Zihao Guo, Nero Ziyu Li, Zihao Shen, and Ziang Yan · *Our Proof* Project

[Read the paper (PDF)](goldbach-below-two.pdf) · [LaTeX source](paper/main.tex) · [Proofs and numerical certificates](supplements/)

In the Li–Liu formulation, an even integer $N$ satisfies $1+\alpha$ if $N=p+rq$, where $p$ and $q$ are primes, $r$ is either $1$ or a prime, and $r\le q^{\alpha-1}$.

| Exponent | Range of even integers | Where to read |
| --- | --- | --- |
| $\alpha=1.737365562$ | Every even $N\ge E_7(14000)$ | Sections 2 and 3 establish the exponent and its explicit threshold. |
| $\alpha=1.99999999$ | Every even $N\ge4$ | Section 4 proves the uniform bound on the smaller prime factor across the full range. |

Here $E_1(t)=10^t$ and $E_{j+1}(t)=10^{E_j(t)}$. The full-range proof uses the squarefree representation bounds of Li and Shen above the range of the verified binary Goldbach computation. [Li–Liu paper](https://arxiv.org/abs/2606.05224) · [Li–Shen preprint](https://zenodo.org/records/24603388) · [Goldbach computation](https://doi.org/10.1090/S0025-5718-2013-02787-1)

## Supplementary material

- [Analytic proofs](supplements/analytic-proofs.zip) contains the expanded arguments for distribution in arithmetic progressions, the sieve weights, and the transfer to an explicit threshold. Start with `INDEX.md` for an English guide to the proof notes, many of which are in Chinese.
- [Numerical supplement](supplements/threshold-supplement.zip) contains the finite sums, directed bounds, and Python verification programs used for the exponent $1.737365562$. Its `INDEX.md` identifies which quantities the programs recompute, which they read from stored bounds, and how to run the more expensive calculations separately.
- For the all-even result, [the proof in Section 4](paper/global.tex) gives the bounds in each range of $N$ and cites the [Li–Shen interval records and verifier](https://github.com/Our-Proof/The-global-1-plus-2-Goldbach-conjecture/tree/fb0c54a25b251d41b5799a687e4920c2fd193f14/section-4).

## Run the numerical checks

From the repository root, run the short [endpoint check](endpoint-check.py) with Python 3. It uses exact rational arithmetic to compare the final upper and lower bounds at two adjacent values of $\alpha-1$.

```sh
python endpoint-check.py
```

For the package checks, use Python 3.11 or later with assertions enabled. These commands extract the numerical supplement, verify its file hashes, and run the checks on the finite sums and the endpoint comparison. Both commands use the Python standard library.

```sh
python -m zipfile -e supplements/threshold-supplement.zip threshold-supplement
python threshold-supplement/check.py
```

At $\alpha=1.737365562$ the final normalized lower bound is greater than $6.408362\times10^{-9}$. The analytic estimates entering this calculation are given in the paper and the proof supplement.

## Build the paper

The source includes the figure as a PDF. For a clean build, run pdfLaTeX three times to resolve the contents and theorem references.

```sh
cd paper
pdflatex -halt-on-error main.tex
pdflatex -halt-on-error main.tex
pdflatex -halt-on-error main.tex
```

The output is `paper/main.pdf`. The [figure source](paper/factor-region.py) uses Matplotlib if you wish to redraw it.
