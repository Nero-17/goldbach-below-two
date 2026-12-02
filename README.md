# An explicit threshold for $1+1.70$ in Goldbach’s problem and a bound for all even integers

Zihao Guo, Nero Ziyu Li, Zhengwang Luo, Zihao Shen, and Ziang Yan · *Our Proof* Project

[Read the paper (PDF)](goldbach-below-two.pdf) · [LaTeX source](paper/arxiv.tex) · [Download the 1.70 certificate](supplements/sieve-170.zip)

An even integer $N$ satisfies $1+\alpha$ in the Li–Liu formulation if $N=p+rq$, where $p,q$ are primes, $r$ is either 1 or a prime, and $r\le q^{\alpha-1}$. The title uses $1.70$ for the explicit-threshold result. Its proved exponent is $1.699998$, so the same representations also satisfy the bound at $1.70$. [Li–Liu paper](https://arxiv.org/abs/2606.05224)

| Exponent $\alpha$ | Range of even integers | Result in the paper |
| --- | --- | --- |
| $1.699998$ | Every even $N\ge E_7(14000)$ | Theorem 3.12 gives $D_{0.699998}(N)>(3439258/10^{12})H_N$. |
| $1.9996$ | Every even $N\ge4$ | Theorem 4.1 gives a representation with $r\le q^{2499/2500}$. |

Here $E_1(t)=10^t$ and $E_{j+1}(t)=10^{E_j(t)}$. The count $D_b(N)$ counts distinct prime summands $p$ satisfying the factor bound at $b=\alpha-1$. Its normalization is $H_N=C_NN/(\log N)^2$, with the singular factor $C_N$ defined in Section 1.

Starting from Zhu’s twelve-band sieve, the proof uses a signed weight and a second application of Buchstab’s identity in eight double-marked sums. A separate upper bound controls the excluded semiprimes with $q^{0.699998}<r\le q$. The finite error estimates apply to each even integer above the stated threshold. [Signed weight and eight rows](paper/signed-weights.tex) · [Explicit threshold proof](paper/signed-threshold.tex) · [Zhu’s preprint](https://doi.org/10.5281/zenodo.24690767) · [Dirichlet zero theorem used in the distribution estimates](https://math.mit.edu/~drew/grh/)

The all-even proof combines the squarefree representation bounds of Li and Shen, explicit interval estimates, and the verified binary Goldbach range. [Section 4](paper/global.tex) · [Li–Shen preprint](https://zenodo.org/records/24603388) · [Goldbach computation](https://doi.org/10.1090/S0025-5718-2013-02787-1)

Section 5 recalls Chen’s Theorem II for each fixed even shift. For the shift $2$, Runbo Li’s lower bound and Lindong Wei’s rank-three upper sieve give infinitely many primes $p$ with $p+2=rq$ and $r\le q^{0.699998}$, where $q$ is prime and $r$ is 1 or prime. [Proof](paper/shifted-primes.tex) · [Li, Theorem 1.3](https://doi.org/10.59277/mrar.2026.28.78.1.2.39) · [Wei, §6 and Table 1](https://doi.org/10.5281/zenodo.24591257)

## Verify the 1.70 certificate

From the repository root, use Python 3.10 or later with assertions enabled. The verifier uses the standard library and runs offline.

~~~sh
python -m zipfile -e supplements/sieve-170.zip sieve-170
python sieve-170/verify.py
~~~

The verifier checks the SHA-256 manifest, reconstructs the 190-row comparison over 32,044 angular patterns, and compares the eight published row bounds with the independent integer totals covering 37,884 parent boxes. It then encloses the coefficient in the final lower bound strictly between $3439258/10^{12}$ and $3439259/10^{12}$. The README inside the archive gives the C++ commands for recomputing the eight underlying integrations.

## Supporting proofs and checks

| Files | Contents |
| --- | --- |
| [All-even certificate](supplements/Q148-R015-all-even-19996.zip) | Proof and offline verifier for $1.9996$, including 1,904 finite intervals below $\log N=980$. |
| [Twelve-band certificate](supplements/zhu-proof-package.zip) · [Comparison script](check-comparison.py) | Intermediate twelve-band estimate at $1.7077$ and the coarser mesh at $1.708371$. |
| [Analytic proofs](supplements/analytic-proofs.zip) | Expanded distribution, sieve and finite-transfer arguments. The archive includes an English index. |
| [Eight-band certificate](supplements/threshold-supplement.zip) · [Endpoint script](endpoint-check.py) | Directed bounds and finite sums for the earlier exponent $1.737365562$. |

## Build the paper

The main manuscript is in the [arXiv source](paper/arxiv.tex). The [default LaTeX entry point](paper/main.tex) includes that file. The proof sections and the compiled figure are in the same directory. From the repository root, run

~~~sh
cd paper
pdflatex -halt-on-error main.tex
pdflatex -halt-on-error main.tex
pdflatex -halt-on-error main.tex
~~~

The output is `paper/main.pdf`. The [figure source](paper/factor-region.py) uses Matplotlib.

## Lean 4 formalization

A Lean 4.36 formalization of the main theorems, sieve library, distribution estimates, and kernel-checked certificates lives in [`lean/`](lean/README.md). To build and check axioms:

~~~sh
cd lean
lake build
lake env lean AxiomsCheck.lean
~~~

## Use of generative AI

OpenAI Codex (GPT-6.2 Astra) assisted in deriving and checking the sieve estimates for the explicit threshold and the all-even theorem. It also helped the authors implement and test the numerical certificates and prepare the manuscript.
