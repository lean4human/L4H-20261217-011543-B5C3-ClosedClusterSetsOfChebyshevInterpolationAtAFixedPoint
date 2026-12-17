# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős’s closed cluster set problem for Chebyshev interpolation at a fixed point

## Original statement

    Is it true that for every such fixed $x_0$ and every nonempty closed set $A$ in the extended real line $\overline{\mathbb R}=[-\infty,+\infty]$ with its order topology, there is a continuous $f\colon[-1,1]\to\mathbb R$ such that $A$ is exactly the set of subsequential limits of $\big((L_n f)(x_0)\big)_{n\ge 1}$ in $\overline{\mathbb R}$? The sequence uses every row in increasing order of $n$, and limits may equal $-\infty$ or $+\infty$.

## Source or original work

    Paul Erdős, Corrections to two of my papers (1943), pp. 647–648.

## Definitions and assumptions

    Let $p$ and $q$ be positive odd integers and fix $x_0=\cos(\pi p/q)$. For each positive integer $n$, use the $n$ roots of the Chebyshev polynomial of the first kind $T_n$ as the interpolation nodes, where $T_n(\cos\theta)=\cos(n\theta)$. Explicitly, these nodes are
    
    $$a_{n,k}=\cos\!\left(\frac{(2k-1)\pi}{2n}\right),\qquad 1\le k\le n.$$
    
    For a continuous $f\colon[-1,1]\to\mathbb R$, let $L_n f$ be the polynomial of degree at most $n-1$ that satisfies $(L_n f)(a_{n,k})=f(a_{n,k})$ for all $1\le k\le n$.
