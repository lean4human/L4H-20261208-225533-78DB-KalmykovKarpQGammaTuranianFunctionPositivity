# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kalmykov–Karp Conjecture 1 on positivity of the reciprocal q-gamma Turánian

## Original statement

    For $0<q<1$ and a doubly positive real sequence $(g_n)_{n\ge0}$, let
    $$
    g(t;x)=\sum_{n=0}^{\infty}g_n x^n\,R_q(t+n),
    \qquad R_q(t)=\frac{(q^t;q)_\infty}{(q;q)_\infty(1-q)^{1-t}}.
    $$
    Here $R_q$ is the reciprocal $q$-gamma function. Write $R_g$ for the radius of convergence of the series at the unshifted parameter $\mu$.
    
    For every such $q$ and sequence, all real $\alpha,\beta>0$ and $\mu\ge\max(-\beta,-1)$, and every real $0<x<R_g$, does the strict inequality
    $$
    g(\mu+\alpha;x)g(\mu+\beta;x)-g(\mu;x)g(\mu+\alpha+\beta;x)>0
    $$
    hold?

## Source or original work

    Kalmykov and Karp pose the extension to all real shifts α > 0 in §3, Conjecture 1, printed p. 12 of arXiv:1702.03788v1. This question concerns strict positivity of the function in Theorem 3, printed p. 11. The same conjecture separately extends the theorem's following conclusion about the coefficients of the Turánian.

## Definitions and assumptions

    For real $a$, $(a;q)_\infty=\prod_{j=0}^{\infty}(1-aq^j)$. The product formula for $R_q$ gives its value $0$ at each nonpositive integer.
    
    A doubly positive sequence has nonnegative terms, at least one nonzero term, and satisfies $g_n^2\ge g_{n-1}g_{n+1}$ for every integer $n\ge1$. It has no internal zeros. For integers $0\le i<j<k$, $g_i g_k\ne0$ implies $g_j\ne0$. The function inequality allows arbitrary positive real shifts $\alpha$ and $\beta$, including $\alpha>\beta+1$.
