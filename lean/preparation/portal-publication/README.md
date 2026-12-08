# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Karp–Zhang Conjecture 4.2 on coefficientwise log-concavity of the Catalan-power series

## Original statement

    For a fixed real sequence $h=(h_k)_{k\ge 0}$ and $t\ge 0$, set
    $$
    a_k(t)=\frac{(t)_{2k}}{(t+1)_k\,k!},
    \qquad H(t;x)=\sum_{k\ge 0}h_k a_k(t)x^k,
    $$
    where $(t)_0=1$ and $(t)_n=\prod_{j=0}^{n-1}(t+j)$ for $n\ge 1$. Suppose $h$ is log-concave in the sense of Definition 1.1. Prove that for all nonnegative real $\mu,\alpha,\beta$, every coefficient of $H(\mu+\alpha;x)H(\mu+\beta;x)-H(\mu;x)H(\mu+\alpha+\beta;x)$ is nonnegative. Equivalently, for every integer $m\ge 0$,
    $$
    \sum_{k=0}^{m} h_k h_{m-k}
    \left[a_k(\mu+\alpha)a_{m-k}(\mu+\beta)-a_k(\mu)a_{m-k}(\mu+\alpha+\beta)\right]\ge 0.
    $$

## Source or original work

    Dmitrii Karp and Yi Zhang, Log-concavity and log-convexity of series containing multiple Pochhammer symbols, arXiv:2305.09029v3 (2023). Journal DOI 10.1007/s13540-023-00238-0. §4, Conjecture 4.2 (log-concavity clause) and equation (15), p. 8. See §1, equation (2), p. 1 and Definition 1.1, p. 2.

## Definitions and assumptions

    The sequence $h$ is nonnegative, has at least one positive term and satisfies $h_k^2\ge h_{k-1}h_{k+1}$ for each integer $k\ge 1$. Its support is an interval of integers. In the notation of Definition 1.1, whenever $h_N=0$ for some integer $N\ge 0$, either $h_{N+i}=0$ for every integer $i\ge 0$ or $h_{N-i}=0$ for every integer $0\le i\le N$. The same sequence is used at all parameter values. The series and its products are formal.
