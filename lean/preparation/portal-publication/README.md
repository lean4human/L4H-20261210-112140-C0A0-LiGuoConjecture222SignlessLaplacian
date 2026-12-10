# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Li–Guo Conjecture 2.22 on signless Laplacian eigenvalues and degree sequences

## Original statement

    Let $G$ be a finite simple undirected graph on $n$ vertices with degree sequence $d_1\ge d_2\ge\cdots\ge d_n$ and $d_1>0$. Let $A(G)$ be its adjacency matrix and $D(G)$ its diagonal degree matrix. Write $q_1\ge q_2\ge\cdots\ge q_n$ for the eigenvalues of the signless Laplacian $Q(G)=D(G)+A(G)$, counted with algebraic multiplicity. Is it true for every such graph that
    $$\sum_{q_i\ge 2}(q_i-2)^2\le\left(1-\frac{1}{d_1}\right)\sum_{i=1}^n d_i(d_i-1)?$$

## Source or original work

    Wen-Jun Li and Ji-Ming Guo, “A new conjecture on Laplacian eigenvalues and degree sequence of a graph,” Filomat 39(13) (2025), 4551–4564. DOI 10.2298/FIL2513551L. §2, Conjecture 2.22, printed p. 4564 (PDF p. 14). The definition Q = D + A and ordered eigenvalues are in §1, printed p. 4551 (PDF p. 1).

## Definitions and assumptions

    The graph is finite, simple, undirected and has at least one edge, so $d_1=\Delta(G)>0$ and the denominator is defined. There is no connectedness, regularity, or cycle-order restriction. In Lean the spectrum is represented by the real roots of the characteristic polynomial of the real symmetric matrix $Q(G)$, retaining multiplicity. The summation uses $\max(q-2,0)^2$, including a zero contribution at $q=2$.
