# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    DeBrota, Fuchs and Stacey’s Conjecture 1 on orthogonal pairs in a rank-one qutrit MIC

## Original statement

    Let $(E_a)_{a=0}^{8}$ be any rank-one minimal informationally complete measurement (MIC) on $\mathbb{C}^3$. Two distinct effects $E_a$ and $E_b$ are orthogonal when $\operatorname{tr}(E_aE_b)=0$. Conjecture 1 asserts that every such measurement satisfies
    $$
    \#\bigl\{(a,b): 0\le a<b\le 8,\ \operatorname{tr}(E_a E_b)=0\bigr\}\le 7.
    $$

## Source or original work

    John B. DeBrota, Christopher A. Fuchs and Blake C. Stacey, The Varieties of Minimal Tomographically Complete Measurements, arXiv:1812.08762v5 (2020). §2, Conjecture 1, printed p. 6, immediately after Example 1 and equation (19). The MIC and Gram matrix conventions are in §1, pp. 1–2, equations (1)–(2).

## Definitions and assumptions

    Each effect $E_a\in M_3(\mathbb{C})$ is positive semidefinite and has rank one, and $\sum_{a=0}^{8}E_a=I_3$. The nine effects span the real vector space of Hermitian $3\times 3$ matrices. The quantifier ranges over MICs with equal or unequal effect traces. The condition $a<b$ counts each unordered pair once.
