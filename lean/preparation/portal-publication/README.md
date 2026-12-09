# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cube polynomials of associated Mersenne graphs

## Original statement

    For a positive integer $n$, the associated Mersenne graph $\mathcal{M}_n$ has as vertices the binary words of length $n$ in which every circular run of ones is immediately followed by a strictly longer run of zeros. Two vertices are adjacent when their Hamming distance is one.
    
    Let $c_{n,k}$ count the vertex subsets of $\mathcal{M}_n$ whose induced subgraph is isomorphic to the Boolean hypercube $Q_k$. Its cube polynomial is $C_n(x)=\sum_{k=0}^n c_{n,k}x^k$. Determine $C_n(x)$ for every $n\ge 1$ by proving that $S(z)=\sum_{n\ge 1}C_n(x)z^n$ satisfies
    $$
    S(z)(1-z^2)D=N(1-z^2)-2z^2D,qquad
    D=1-z-z^2-xz^3-x(1+x)z^5,qquad
    N=z+2z^2+3xz^3+5x(1+x)z^5.
    $$

## Source or original work

    Jianxin Wei and Yujun Yang, Associated Mersenne graphs, arXiv:2407.08237v1, §6, Question 6.3. Theorems 3.1 and 3.8 give the vertex count and an edge count formula, respectively. The generating series formula is due to the TrureTuring project.

## Definitions and assumptions

    The coordinates are labelled, so rotating a word can give a different vertex. The all-ones word is excluded and the all-zero word is admitted. Each inducing vertex subset is counted once. Since $Q_0$ has one vertex, $c_{n,0}$ is the vertex count, and $c_{n,1}$ is the edge count. The identity is in $\mathbb{Z}[x][[z]]$. The multiplier $(1-z^2)D$ has constant coefficient $1$ in $z$, so the identity uniquely determines every $C_n(x)$. The series starts at $n=1$. Under the empty-word convention in §1, $\mathcal{M}_0$ has one vertex and $C_0(x)=1$.
