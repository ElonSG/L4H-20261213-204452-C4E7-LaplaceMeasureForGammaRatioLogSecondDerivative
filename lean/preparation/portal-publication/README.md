# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Explicit Laplace measure for the second derivative of the logarithm of a gamma ratio

## Original statement

    Show that the following explicit density gives the nonnegative measure requested in Section 6.1.
    $$
    D(s)=s\left[
      \sum_{i=1}^m\frac{1}{e^{s/\alpha_i}-1}
     +\sum_{j=1}^n\frac{1}{e^{s/\beta_j}-1}
     -\rho\sum_{i=1}^m\sum_{j=1}^n\frac{1}{e^{s/\lambda_{ij}}-1}
    \right],\qquad s>0.
    $$
    Prove $D(s)\ge 0$ for every $s>0$. For each Borel set $A\subseteq\mathbb{R}$, put $\sigma(A)=\int_{A\cap(0,\infty)}D(s)\,ds$. Thus $\sigma((-\infty,0])=0$. Prove that for every $t>0$ the following integral converges and the equality holds.
    $$
    (\log f)''(t)=\int_{(0,\infty)}e^{-ts}\,d\sigma(s).
    $$

## Source or original work

    Feng Qi, Wen-Hui Li, Shu-Bin Yu, Xin-Yu Du, Bai-Ni Guo. A Ratio of Many Gamma Functions and Its Properties with Applications. arXiv:1911.05883v1, 14 November 2019. Page 8, Section 6.1, First open problem.

## Definitions and assumptions

    Let $m,n$ be positive integers, let $\lambda=(\lambda_{ij})_{1\le i\le m,\ 1\le j\le n}$ have strictly positive real entries, and let $\rho\in\mathbb{R}$ satisfy $\rho\le 2$. Define $\alpha_i=\sum_{j=1}^n\lambda_{ij}$ and $\beta_j=\sum_{i=1}^m\lambda_{ij}$. For $t>0$ set
    $$
    f(t)=\frac{\displaystyle\prod_{i=1}^m\Gamma(1+\alpha_i t)\,\prod_{j=1}^n\Gamma(1+\beta_j t)}
    {\displaystyle\left(\prod_{i=1}^m\prod_{j=1}^n\Gamma(1+\lambda_{ij}t)\right)^\rho}.
    $$
