# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Equidistribution of Class 69 mesh patterns on involutions (Conjecture 1)

## Original statement

    Let $P_a=(12,R_a)$ for $a\in\{0,1,2,3\}$ be the four mesh patterns of Class 69, in the order given in Conjecture 1. Each cell is indexed by its lower-left corner.
    
    $$
    \begin{aligned}
    R_0 &= \{(1,2),(1,1),(2,1),(0,0)\},\\
    R_1 &= \{(2,2),(0,1),(1,1),(1,0)\},\\
    R_2 &= \{(0,2),(1,1),(2,1),(1,0)\},\\
    R_3 &= \{(1,2),(0,1),(1,1),(2,0)\}.
    \end{aligned}
    $$
    
    In a permutation $\sigma\in S_n$, an occurrence of $P_a$ is a pair of positions $i<j$ with $\sigma(i)<\sigma(j)$. For every other position $r$, the cell indexed by the number of selected positions to the left of $r$ and the number of selected values below $\sigma(r)$ must lie outside $R_a$.
    
    Let $N_{n,k}(a)$ count the involutions in $S_n$ with exactly $k$ occurrences of $P_a$. Is $N_{n,k}(a)=N_{n,k}(b)$ for every $n,k\ge 0$ and every $a,b\in\{0,1,2,3\}$?

## Source or original work

    Qi Fang, Shishuo Fu, Sergey Kitaev, Haijun Li, Xinyu Su and Ziyao Sun, On mesh patterns of short length: Equidistribution and enumeration, arXiv:2606.14367v1 (12 June 2026), DOI 10.48550/arXiv.2606.14367. Concluding remarks, Conjecture 1, p. 17 (PDF p. 17). The four Class 69 patterns also appear in Remark 1.3 on p. 3.

## Definitions and assumptions

    $n$ and $k$ are nonnegative integers. $S_n$ is the set of permutations of $\{1,\ldots,n\}$, including the empty permutation for $n=0$. An involution is a permutation $\sigma$ with $\sigma^2=\mathrm{id}$, so fixed points are allowed. The case $k=0$ counts avoiders.
