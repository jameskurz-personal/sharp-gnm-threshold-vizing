# The Sharp $G(n,m)$ Domination Concentration Threshold at $m = n^{5/4}$ and Vizing's Conjecture Down to $n^{-4/5+\varepsilon}$

**James Kurz** · Independent Researcher · `james.kurz@gmail.com` · [ORCID 0009-0005-1784-7675](https://orcid.org/0009-0005-1784-7675)

![Sharp G(n,m) Domination Threshold at m = n^{5/4} and Vizing's Conjecture Down to n^{-4/5+ε}](assets/social-preview.png)

In random graphs, the domination number $\gamma(H)$ exhibits a sharp staircase of concentration thresholds governed by successive global graph statistics. Conditioning on no global statistics gives two-point concentration of $\gamma(G(n,p))$ down to $p \ge (\ln n)^3 n^{-2/3}$ (Bohman, Warnke, and Zhu, 2024), matching the regime where Chen (2026) proved Vizing's conjecture $\gamma(G \square H) \ge \gamma(G)\gamma(H)$ for all finite $G$. Conditioning on the edge count $m$ pushed both theorems to $m \ge n^{5/4}(\ln n)^3$ ($p \ge (\ln n)^3 n^{-3/4}$).

This 37-page manuscript proves that $m = n^{5/4}$ is not a proof-technique artifact but the true phase-transition exponent where two-point concentration of $\gamma(G(n,m))$ breaks down, driven by fluctuations of the empirical degree variance $S_2 = \sum_v (d_v - \bar{d})^2$. Conditioning further on the full degree sequence $D$ restores uniform two-point concentration down to the $4$-vertex path / degree-assortativity scale $p = n^{-4/5}$, which in turn extends Vizing's conjecture for $H \sim G(n,p)$ against every finite graph $G$ down a full further rung to $p \ge n^{-4/5+\varepsilon}$.

## Main Results

- **Theorem 1.1 (Vizing's conjecture for $G(n,p)$ down to $n^{-4/5+\varepsilon}$):** For every $\varepsilon > 0$ and every $n^{-4/5+\varepsilon} \le p \le 1$, with probability tending to $1$ as $n \to \infty$, $H \sim G(n,p)$ satisfies $\gamma(G \square H) \ge \gamma(G)\gamma(H)$ simultaneously for every finite graph $G$.
- **Theorem 1.2 (Sharp $G(n,m)$ domination concentration threshold at $m = n^{5/4}$):** Combined with two-point concentration above $m = n^{5/4}(\ln n)^3$, for every $\varepsilon \in (0, 1/20)$ and every $n^{6/5+\varepsilon} \le m \le n^{5/4}(\ln n)^{3/2}/\tau(n)$ ($\tau \to \infty$), every interval $I$ of $j$ consecutive integers satisfies
  $$\mathbb{P}\bigl[\gamma(G(n,m)) \in I\bigr] \le \frac{2(j+2)(\ln n)^2}{\sqrt{R_2(m)}} + o(1),$$
  uniformly in $I$ and $j$, where $\sqrt{R_2(m)} = (1 - O(\ln \ell_1 / \ell_1)) \ell_1^5 / (\sqrt{2} n^{3/2}p^2) \to \infty$ ($\ell_1 = \ln(np)$). Thus $\gamma(G(n,m))$ fails to concentrate on any interval of length $o(\sqrt{R_2(m)}/(\ln n)^2)$.
- **Theorem 1.3 (Uniform two-point concentration given a typical degree sequence):** Across $n^{-4/5+\varepsilon} \le p \le (\ln n)^3 n^{-3/4}$, there exist explicit sets $\mathcal{D}_p$ of typical degree sequences with $\mathbb{P}[D(G(n,p)) \in \mathcal{D}_p] \to 1$ such that, uniformly over $D \in \mathcal{D}_p$,
  $$\mathbb{P}_D\bigl[\gamma(G(n,D)) \in \{s(D) - 1, s(D)\}\bigr] \to 1.$$

The proof combines exact degree-sequence block factorization, Krawtchouk Walsh-spectrum annihilation of stars and $2K_2$ (with $C_6$ vs. $2C_3$ witnessing $P_4$ non-measurability), an unequal-block stratified-sample concavity theorem (Lemma 7-H), an affine reference profile (Lemma F), 10-piece heterogeneous simplicity cancellation (Lemma 10-H), and a bivariate conditional CLT for $(S_2, S_3)$ given $\sum d_v = 2m$ (Lemma C).

## Quick Verification

Install Python dependencies (`pip install -r requirements.txt`) and run the Python suites, YAML checks, and temporary-directory LaTeX build:

```bash
./verify_all.sh --python-only
```

With [`elan`](https://github.com/leanprover/elan) installed, fetch the Mathlib cache and run the 4-gate Lean 4.37.0 companion audit (or run `./verify_all.sh` for both parts together):

```bash
(cd lean && lake exe cache get)
./verify_all.sh --lean-only
```

### Deterministic Python Verification Suites (`scripts/`)

1. [`scripts/check_hyps_and_sizebias.py`](scripts/check_hyps_and_sizebias.py): High-precision (`mpmath`) evaluation of Hypothesis S and the size-biased overlap law at $n = 10^{100}$ and $n = 10^{300}$.
2. [`scripts/check_lemma7h_exact.py`](scripts/check_lemma7h_exact.py): Exact 2D-convolution verification of unequal-block stratified concavity (Lemma 7-H) across 6 unequal-block configurations ($0$ violations).
3. [`scripts/check_lemmaC_clt.py`](scripts/check_lemmaC_clt.py): Empirical verification of the bivariate conditional CLT (Lemma C) comparing $G(n,m)$ and conditioned independent binomials.
4. [`scripts/check_sizebias_small_n.py`](scripts/check_sizebias_small_n.py): Exact small-$n$ bitmask enumeration of all dominating $t$-sets on $G(n,D)$ confirming size-biased degree excess and overlap elevation.
5. [`scripts/check_adversarial_audit.py`](scripts/check_adversarial_audit.py): Six-suite independent audit checking Lemma 1-H and Lemma 10-H exact identities, Lemma F affine profile, 675 adversarial Lemma 7-H tuples plus 594 bimodal 2D-DP cases, Lemma C exact moments and CF bounds, and all 26 asymptotic exponents.

### Lean 4.37.0 Companion Formalization (`lean/`)

[`lean/`](lean/) contains `14` `module`-headed Lean 4.37.0 files (`7,541` lines total) auditing `38` headline theorems in `DegSeqVizing` and their `38` wrapper re-exports in `PalomarDegSeq` (`76/76` declarations in [`lean/Audit.lean`](lean/Audit.lean) strictly under `[propext, Classical.choice, Quot.sound]`, zero `sorry` in all proof files):

| Layer | Modules | Machine-Checked Results |
|---|---|---|
| Layer 1 (Structural) | [`BlockFactorization.lean`](lean/DegSeqVizing/BlockFactorization.lean), [`WalshAndTrees.lean`](lean/DegSeqVizing/WalshAndTrees.lean) | Exact `SimpleGraph` block factorization (Prop. 2.1), Krawtchouk Walsh star & $2K_2$ annihilation, $C_6$ vs. $2C_3$ $P_4$ witness (Prop. 2.2), regular $\operatorname{inj}(P_4) + \operatorname{inj}(C_3)$ and tree homomorphisms (Prop. 2.3) |
| Layer 2 (Algebraic) | [`HeteroSimplicity.lean`](lean/DegSeqVizing/HeteroSimplicity.lean) | Lemma 1-H block reduction, Lemma 10-H ten-piece identities & leading constant $\Gamma_1$, Lemma F affine reference profile with $\partial_x^2 \bar{A}^{\mathrm{lin}} \equiv 0$ |
| Layer 3 (Concavity) | [`StratifiedUnequal.lean`](lean/DegSeqVizing/StratifiedUnequal.lean) | Full unequal-block stratified-sample concavity (Lemma 7-H): exact Hessian bounds, exponent bound, and block-level inequality |
| Layer 4 (Fourier / CLT) | [`BivariateCLT.lean`](lean/DegSeqVizing/BivariateCLT.lean) | Exact finite Fourier inversion via `intervalIntegral`, orthogonalized moments, exact $\operatorname{Bin}(m,p)$ moments through order 4, Lemma C Steps 4–5 CF bounds |
| Layer 5 (Reductions & Domains) | [`DomDefs.lean`](lean/DegSeqVizing/DomDefs.lean), [`CFR.lean`](lean/DegSeqVizing/CFR.lean), [`TheoremE0.lean`](lean/DegSeqVizing/TheoremE0.lean), [`AsymptoticReductions.lean`](lean/DegSeqVizing/AsymptoticReductions.lean), [`EnumHypotheses.lean`](lean/DegSeqVizing/EnumHypotheses.lean) | Unimodal averaging (Lemma A$'$), Pin-Free Theorem $\mathrm{E}_0$, conditional `Filter.atTop` reductions for Theorems 1.1–1.3, and all 7 asymptotic domain checks for McKay–Wormald (1991), Greenhill–McKay–Wang (2006), and Liebenau–Wormald (2023) |

## Repository Layout

- [`paper/paper.pdf`](paper/paper.pdf) and [`paper/paper.tex`](paper/paper.tex): 37-page standalone manuscript (compiles with Tectonic with `0` errors, `0` warnings, `0` bad boxes).
- [`scripts/`](scripts/): Five deterministic Python verification scripts and [`requirements.txt`](requirements.txt).
- [`lean/`](lean/): Standalone Lean 4.37.0 formalization (`14` `module`-headed files, [`lean/formalization.yaml`](lean/formalization.yaml), [`lean/verify_all.sh`](lean/verify_all.sh)).
- [`verify_all.sh`](verify_all.sh) and [`.github/workflows/verify.yml`](.github/workflows/verify.yml): Local and CI verification runners.
- [`CITATION.cff`](CITATION.cff), [`LICENSE`](LICENSE), [`paper/LICENSE.md`](paper/LICENSE.md), and [`assets/social-preview.png`](assets/social-preview.png).

## About and Scope

**Author:** James Kurz · Independent Researcher · `james.kurz@gmail.com` · [ORCID 0009-0005-1784-7675](https://orcid.org/0009-0005-1784-7675)

This work was developed with AI assistance for proof discovery, independent cross-checking, Lean 4 formalization, and verification scripts. The author has not independently checked every line of every written proof by hand, and the manuscript has not undergone external human peer review. The asymptotic probabilistic theorems (Theorems 1.1, 1.2, and 1.3) rest on the proofs in [`paper/paper.pdf`](paper/paper.pdf) (invoking five standard external literature theorems documented in Section 10 and [`lean/formalization.yaml`](lean/formalization.yaml)); the Lean 4.37.0 library mechanically checks the 38 structural, algebraic, concavity, Fourier, unimodal-averaging, reception, conditional `Filter.atTop` reduction, and enumeration-domain theorems listed in Table 2, and the Python scripts numerically stress-test finite lemmas, high-precision expansions, and asymptotic exponents. Comments and corrections are welcome at `james.kurz@gmail.com`.

- [Paper (PDF)](paper/paper.pdf) · [LaTeX source](paper/paper.tex)
- Citation metadata: [`CITATION.cff`](CITATION.cff) (MIT License for code, Lean proofs, and CI; CC BY 4.0 for manuscript, figures, and documentation).
