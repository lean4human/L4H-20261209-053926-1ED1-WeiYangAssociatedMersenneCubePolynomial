# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cube polynomials of associated Mersenne graphs

## Original statement

    For a positive integer $n$, the associated Mersenne graph $\mathcal{M}_n$ has as vertices the binary words of length $n$ in which every circular run of ones is immediately followed by a strictly longer run of zeros. Two vertices are adjacent when their Hamming distance is one.
    
    Let $c_{n,k}$ count the vertex subsets of $\mathcal{M}_n$ whose induced subgraph is isomorphic to the Boolean hypercube $Q_k$. Its cube polynomial is $C_n(x)=\sum_{k=0}^n c_{n,k}x^k$. Determine $C_n(x)$ for every $n\ge 1$ by proving that $S(z)=\sum_{n\ge 1}C_n(x)z^n$ satisfies
    $$
    S(z)(1-z^2)D=N(1-z^2)-2z^2D,\qquad
    D=1-z-z^2-xz^3-x(1+x)z^5,\qquad
    N=z+2z^2+3xz^3+5x(1+x)z^5.
    $$

## Source or original work

    Jianxin Wei and Yujun Yang, Associated Mersenne graphs, arXiv:2407.08237v1, §6, Question 6.3. Theorems 3.1 and 3.8 give the vertex count and an edge count formula, respectively. The generating series formula is due to the TrureTuring project.

## Definitions and assumptions

    The coordinates are labelled, so rotating a word can give a different vertex. The all-ones word is excluded and the all-zero word is admitted. Each inducing vertex subset is counted once. Since $Q_0$ has one vertex, $c_{n,0}$ is the vertex count, and $c_{n,1}$ is the edge count. The identity is in $\mathbb{Z}[x][[z]]$. The multiplier $(1-z^2)D$ has constant coefficient $1$ in $z$, so the identity uniquely determines every $C_n(x)$. The series starts at $n=1$. Under the empty-word convention in §1, $\mathcal{M}_0$ has one vertex and $C_0(x)=1$.

## Source attribution

Authors: Jianxin Wei, Yujun Yang

Location: §6, p. 18, Question 6.3 and the definition of the cube polynomial immediately preceding it.

Jianxin Wei and Yujun Yang asked for the cube polynomial in Question 6.3 of the 2024 preprint. Their Theorems 3.1 and 3.8 concern the vertex and edge counts. The TrureTuring project proves the full generating series identity in D5.S3.Combinatorics.Hamming.AssociatedMersenneCubePolynomial.result at commit 837f9c718ae0607cf45876459311ba4677717d22.

Previous manuscript commit: `dc4041fd43ef25c4d2054a055705b8db99daa317`

## 中文题面

对正整数 $n$，关联梅森图 $\mathcal{M}_n$ 的顶点是长度为 $n$ 的二进制串。在循环排列中，每段连续的 $1$ 紧接着一段严格更长的连续 $0$，这里的每一段都是极大的。两个顶点的汉明距离为 $1$ 时相邻。

令 $c_{n,k}$ 为 $\mathcal{M}_n$ 中诱导子图同构于布尔超立方体 $Q_k$ 的顶点子集数。其立方体多项式为 $C_n(x)=\sum_{k=0}^n c_{n,k}x^k$。对每个 $n\ge 1$ 求出 $C_n(x)$，具体地，证明 $S(z)=\sum_{n\ge 1}C_n(x)z^n$ 满足
$$
S(z)(1-z^2)D=N(1-z^2)-2z^2D,\qquad
D=1-z-z^2-xz^3-x(1+x)z^5,\qquad
N=z+2z^2+3xz^3+5x(1+x)z^5.
$$

## 中文假设

坐标有标号，循环移位可以得到不同的顶点。全 $1$ 串不在顶点集中，全 $0$ 串在顶点集中。每个诱导出超立方体的顶点子集只计一次。$Q_0$ 只有一个顶点，因此 $c_{n,0}$ 是顶点数，$c_{n,1}$ 是边数。等式在 $\mathbb{Z}[x][[z]]$ 中成立。乘子 $(1-z^2)D$ 关于 $z$ 的常数项为 $1$，因此等式唯一确定所有 $C_n(x)$。 级数从 $n=1$ 开始。按第 1 节的空串约定，$\mathcal{M}_0$ 有一个顶点，且 $C_0(x)=1$。
