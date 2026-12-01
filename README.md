# The $1+\alpha$ Goldbach conjecture for $\alpha<2$

**All even integers and an explicit threshold**  
Zihao Guo, Nero Ziyu Li, Zihao Shen, and Ziang Yan · *Our Proof* Project

[Read the paper (PDF)](goldbach-below-two.pdf) · [LaTeX source](paper/main.tex) · [Proofs and numerical certificates](supplements/)

In the Li–Liu formulation, an even integer $N$ satisfies $1+\alpha$ if $N=p+rq$, where $p$ and $q$ are primes, $r$ is either $1$ or a prime, and $r\le q^{\alpha-1}$.

| Exponent | Range of even integers | Where to read |
| --- | --- | --- |
| $\alpha=1.7077$ | Every even $N\ge E_7(14000)$ | Sections 2 and 3 give a twelve-band comparison and bound the errors at each even integer. A coarser mesh gives $\alpha=1.708371$ at the same threshold. |
| $\alpha=1.9996$ | Every even $N\ge4$ | Section 4 combines squarefree representation counts with finite interval bounds and the verified binary Goldbach range. |

Here $E_1(t)=10^t$ and $E_{j+1}(t)=10^{E_j(t)}$. The full-range proof uses the squarefree representation bounds of Li and Shen above the range of the verified binary Goldbach computation. [Li–Liu paper](https://arxiv.org/abs/2606.05224) · [Li–Shen preprint](https://zenodo.org/records/24603388) · [Goldbach computation](https://doi.org/10.1090/S0025-5718-2013-02787-1)

Wenqi Zhu's second version gives $\alpha=1.70845$ for sufficiently large even integers with an ineffective threshold. We use Zhu's twelve-band weight, recompute the marked sums and construct an explicit common upper bound for the two terms subtracted from the count. The pointwise distribution estimates use the externally verified zero theorem for Dirichlet L-functions. [Zhu, Theorem 1.3](https://doi.org/10.5281/zenodo.24690767) · [Zero theorem and verification](https://math.mit.edu/~drew/grh/)

## Supplementary material

- [Twelve-band proof and numerical certificate](supplements/zhu-proof-package.zip) contains the calculations for $\alpha=1.7077$ and the coarser mesh. Extract the archive and run `python reproduce.py` in the directory containing that file with Python 3.11 or later. The default check verifies the recorded component outputs, file hashes and final rational comparisons. The package includes the programs and instructions for recomputing the underlying integrals.
- [All-even proof and certificate](supplements/Q148-R015-all-even-19996.zip) contains the proof for $\alpha=1.9996$, the 1,904 finite intervals, their source logs and an offline verifier.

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
