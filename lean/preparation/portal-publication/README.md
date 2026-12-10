# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does a steady prior imply tabletop time reversibility?

## Original statement

    Fix a unitary interaction $U$ between a finite-dimensional system $S$ and environment $E$. With forward environmental state $\xi$, the channel is
    $$
    \mathcal{N}(X)=\operatorname{Tr}_E\!\left[U(X\otimes\xi)U^\dagger\right].
    $$
    Let $\gamma$ be a full-rank prior state on $S$. Assume $\mathcal{N}(\gamma)=\gamma$. Its Petz recovery map is
    $$
    \mathcal{R}_\gamma(X)=\gamma^{1/2}\mathcal{N}^\dagger\!\left(\mathcal{N}(\gamma)^{-1/2}X\mathcal{N}(\gamma)^{-1/2}\right)\gamma^{1/2},
    $$
    where $\mathcal{N}^\dagger$ is the Hilbert–Schmidt adjoint and $\operatorname{Tr}_E$ is the partial trace over $E$.
    
    For every choice of $S,E,U,\xi,\gamma$ satisfying these hypotheses, does there exist a density matrix $\eta$ on $E$ such that
    $$
    \mathcal{R}_\gamma(X)=\operatorname{Tr}_E\!\left[U^\dagger(X\otimes\eta)U\right]
    $$
    for every complex matrix $X$ on $S$? The reverse implementation uses the adjoint of the given interaction $U$.

## Source or original work

    Minjeong Song, Hyukjoon Kwon and Valerio Scarani, Exact and approximate conditions of tabletop reversibility: when is Petz recovery cost-free?, arXiv:2510.26895v1 (30 October 2025). § V (Discussion), item 2, printed p. 9 (PDF p. 9). Definitions 1–2 and Eqs. (1)–(5) are on p. 2.

## Definitions and assumptions

    $U$ is unitary on $S\otimes E$. The matrix $\xi$ is positive semidefinite with trace one. The matrix $\gamma$ is positive definite with trace one, and $\mathcal{N}(\gamma)=\gamma$ ensures the output prior is also full rank. The reverse state $\eta$ is positive semidefinite with trace one and must work for all $X$.
