# Sharp Domination Concentration and Vizing's Conjecture in Sparse Random Graphs

**James Kurz** · Independent Researcher · [james.kurz@gmail.com](mailto:james.kurz@gmail.com) · [ORCID 0009-0005-1784-7675](https://orcid.org/0009-0005-1784-7675)

![Sharp Domination Concentration and Vizing's Conjecture in Sparse Random Graphs](assets/social-preview.png)

A fixed total edge count keeps a random graph's minimum dominating set locked to two consecutive sizes well past the density where unconstrained random graphs lose sharpness, and that tightness implies Vizing's 1968 product conjecture against every finite graph. Previous work pushed two-value concentration down to density $n^{-2/3}$ without constraints and to $n^{-3/4}$ with a fixed edge count. Here we prove that $n^{-3/4}$ (edge count $m = n^{5/4}$) is a sharp phase barrier where fixing only the edge count fails because degree-variance fluctuations take over, and show that conditioning on the full degree sequence restores uniform two-value concentration all the way down to $n^{-4/5}$, advancing Vizing's conjecture for random graphs a full polynomial regime deeper into sparse networks.

[Read the paper (PDF)](paper/paper.pdf) · [LaTeX source](paper/paper.tex) · [Lean 4 formalization](lean/) · [Python verification suites](scripts/)

## Main results

- **Vizing's conjecture down to $n^{-4/5 + \varepsilon}$ (Theorem 1.1).** For every fixed $\varepsilon > 0$ and every $n^{-4/5 + \varepsilon} \le p \le 1$, a random graph $H \sim G(n, p)$ satisfies $\gamma(G \square H) \ge \gamma(G)\gamma(H)$ simultaneously for every finite graph $G$ with probability tending to $1$.
- **Sharp fixed-edge concentration barrier at $m = n^{5/4}$ (Theorem 1.2).** Above $m = n^{5/4}(\ln n)^3$, $\gamma(G(n, m))$ concentrates on two values; below $m = n^{5/4}(\ln n)^{3/2}/\tau(n)$ (down to $n^{6/5 + \varepsilon}$), it spreads out, failing to concentrate on any interval of length $o(\sqrt{R_2(m)}/(\ln n)^2)$, where every $j$-integer interval carries probability at most $2(j + 2)(\ln n)^2/\sqrt{R_2(m)} + o(1)$.
- **Uniform two-point concentration given a typical degree sequence (Theorem 1.3).** Across $n^{-4/5 + \varepsilon} \le p \le (\ln n)^3 n^{-3/4}$, on an explicit high-probability set $\mathcal{D}_p$ of typical degree sequences, $\mathbb{P}_D[\gamma(G(n, D)) \in \{s(D) - 1, s(D)\}] \to 1$ uniformly over $D \in \mathcal{D}_p$.

<details>
<summary>Proof architecture and Lean 4.37.0 coverage</summary>

The argument combines exact degree-sequence block factorization (Prop. 2.1), Krawtchouk Walsh-spectrum annihilation of stars and $2K_2$ (with $C_6$ vs. $2C_3$ witnessing $P_4$ non-measurability), unequal-block stratified-sample concavity (Lemma 7-H), an affine reference profile (Lemma F), 10-piece heterogeneous simplicity cancellation (Lemma 10-H), and a bivariate conditional CLT for $(S_2, S_3)$ given $\sum d_v = 2m$ (Lemma C). All 38 core structural, algebraic, concavity, Fourier, and conditional reduction theorems are kernel-checked in [`lean/`](lean/) (`14` `module`-headed files, `7,541` lines, `76` checked declarations under standard axioms only).

</details>

## Quick Verification

Install Python dependencies (`pip install -r requirements.txt`) and run the Python suites, YAML checks, and temporary-directory LaTeX build:

```bash
./verify_all.sh --python-only
```

With [`elan`](https://github.com/leanprover/elan) installed, fetch the Mathlib cache and run the Lean 4.37.0 companion verification suite (or run `./verify_all.sh` for both parts together):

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

[`lean/`](lean/) contains `14` `module`-headed Lean 4.37.0 files (`7,541` lines total) checking `38` headline theorems in `DegSeqVizing` and their `38` wrapper re-exports in `PalomarDegSeq` (`76/76` declarations in [`lean/Audit.lean`](lean/Audit.lean) strictly under `[propext, Classical.choice, Quot.sound]`, zero `sorry` in all proof files):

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

## Program Context

For random-graph instances of Vizing's conjecture in **Program V (Graph Minors, Subdivisions & Vizing's Conjecture)** ([`program-minors-vizing`](https://github.com/jameskurz-personal?tab=repositories&q=topic:program-minors-vizing)), this paper identifies the $m = n^{5/4}$ fixed-edge concentration barrier for $\gamma(G(n, m))$ and pushes Vizing's conjecture down to $p \ge n^{-4/5 + \varepsilon}$ by conditioning on the degree sequence.

On the deterministic side, [`integer-domination-cartesian-products`](https://github.com/jameskurz-personal/integer-domination-cartesian-products) proves the integer-domination product bound for demand at least three in Lean 4, while [`hadwiger-number-random-graphs`](https://github.com/jameskurz-personal/hadwiger-number-random-graphs) and [`topological-clique-number-random-graphs`](https://github.com/jameskurz-personal/topological-clique-number-random-graphs) study clique minors and subdivisions in random graphs. All seven research programs are collected at [`jameskurz-personal`](https://github.com/jameskurz-personal/jameskurz-personal).

## About and Scope

**Author:** James Kurz · Independent Researcher · [james.kurz@gmail.com](mailto:james.kurz@gmail.com) · [ORCID 0009-0005-1784-7675](https://orcid.org/0009-0005-1784-7675)

This work was developed with AI assistance for proof discovery, independent cross-checking, Lean 4 formalization, and verification scripts. The author has not independently checked every line of every written proof by hand, and the manuscript has not undergone external human peer review. The asymptotic probabilistic theorems (Theorems 1.1, 1.2, and 1.3) rest on the proofs in [`paper/paper.pdf`](paper/paper.pdf) (invoking five standard external literature theorems documented in Section 10 and [`lean/formalization.yaml`](lean/formalization.yaml)); the Lean 4.37.0 library mechanically checks the 38 structural, algebraic, concavity, Fourier, unimodal-averaging, reception, conditional `Filter.atTop` reduction, and enumeration-domain theorems listed in Table 2, and the Python scripts numerically stress-test finite lemmas, high-precision expansions, and asymptotic exponents. Comments and corrections are welcome at [james.kurz@gmail.com](mailto:james.kurz@gmail.com).

- [Paper (PDF)](paper/paper.pdf) · [LaTeX source](paper/paper.tex)
- Citation metadata: [`CITATION.cff`](CITATION.cff) (MIT License for code, Lean proofs, and CI; CC BY 4.0 for manuscript, figures, and documentation).
- Archival records: [Zenodo Concept DOI 10.5281/zenodo.25776678](https://doi.org/10.5281/zenodo.25776678) and [Hexagon 2612.11944](https://hexagonmath.org/2612.11944).
