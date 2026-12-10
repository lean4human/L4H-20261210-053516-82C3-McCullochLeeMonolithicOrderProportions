# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    McCulloch and Lee’s Question 6.1(5) on element orders in monolithic groups

## Original statement

    Does there exist a positive integer $k$ and a real number $r\in(0,1)$ such that infinitely many pairwise nonisomorphic finite nonsolvable monolithic groups $G$ satisfy $\rho_k(G)\ge r$? Does the same existence statement hold for $\rho_k^*(G)\ge r$? Since $\rho_k^*(G)\le\rho_k(G)$, a family meeting the exact-order bound also meets the dividing-order bound for the same $k$ and $r$.

## Source or original work

    Ryan McCulloch and Lee Tae Young, Finite groups with many elements of the same order, arXiv:2602.19340v2 (31 March 2026). DOI 10.48550/arXiv.2602.19340. §6, Question 6.1(5), both proportions, printed p. 29 (PDF p. 29).

## Definitions and assumptions

    A finite group is monolithic if it has a unique minimal nontrivial normal subgroup. Write $o(g)$ for the order of the element $g$ and define the two proportions by
    
    $$
    \rho_k(G)=\frac{\bigl|\{g\in G\colon o(g)\mid k\}\bigr|}{|G|},
    \qquad
    \rho_k^*(G)=\frac{\bigl|\{g\in G\colon o(g)=k\}\bigr|}{|G|}.
    $$
