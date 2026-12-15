# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Principal specialization of the strict poset partition enumerator distinguishes tree posets

## Original statement

    For every integer $n\ge 1$, let $P$ and $Q$ be finite posets with exactly $n$ elements each whose undirected Hasse diagrams are trees. For each such poset $R$, write
    $$
    S_n(R;q)=\sum_{\substack{f:R\to\{0,\ldots,n-1\}\\ f\ \text{strictly order-preserving}}} q^{\sum_{r\in R} f(r)}.
    $$
    The conjecture asserts that $S_n(P;q)=S_n(Q;q)$ in $\mathbb{Z}[q]$ implies that $P$ and $Q$ are isomorphic as posets.

## Source or original work

    Jean-Christophe Aval, Karimatou Djenabou, and Peter R. W. McNamara, Quasisymmetric functions distinguishing trees, Algebraic Combinatorics, volume 6, issue 3, pages 595–614, 2023. Section Five, subsection Three, Conjecture Five dot Two, on printed page 612.

## Definitions and assumptions

    The Hasse graph of a poset is the undirected graph with one edge for each cover relation. A map $f$ is strictly order-preserving if $a<_R b$ implies $f(a)<f(b)$. The polynomial $S_n(R;q)$ is the order-$n$ principal specialization of the strict partition enumerator $\overline{K}_R$, obtained by setting $x_i=q^{i-1}$ for $1\le i\le n$ and $x_i=0$ for $i>n$.

## Source attribution

Authors: Jean-Christophe Aval, Karimatou Djenabou, Peter R. W. McNamara

Location: Section Five, subsection Three, Conjecture Five dot Two, on printed page 612.

Jean-Christophe Aval, Karimatou Djenabou, and Peter R. W. McNamara proposed the conjecture and reported verifying it for all tree posets with at most ten elements.

Previous manuscript commit: `253a395d4de16d8cdca975f8e66b0753bbd563ec`

## 中文题面

对每个整数 $n\ge 1$，设 $P$ 和 $Q$ 是各恰有 $n$ 个元素的有限偏序集，且二者的无向哈斯图都是树。对每个这样的偏序集 $R$，记
$$
S_n(R;q)=\sum_{\substack{f:R\to\{0,\ldots,n-1\}\\ f\text{ 严格保序}}} q^{\sum_{r\in R} f(r)}.
$$
猜想断言，若 $S_n(P;q)=S_n(Q;q)$ 在 $\mathbb{Z}[q]$ 中成立，则 $P$ 与 $Q$ 作为偏序集同构。
