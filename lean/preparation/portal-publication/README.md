# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Krüger–Werner Problem 3 on a single polynomial inequality for bipartite separability

## Original statement

    For every pair of finite local dimensions $m,n\ge 2$, does there exist a real polynomial $f$ in the real and imaginary parts of the matrix entries of a bipartite state, invariant under local unitary conjugation, such that every density operator $\rho$ on $\mathbb{C}^{m}\otimes\mathbb{C}^{n}$ satisfies
    $$
    f(\rho)\ge 0 \quad\Longleftrightarrow\quad \rho\ \text{is separable}?
    $$
    The polynomial may depend on $(m,n)$.

## Source or original work

    O. Krüger and R. F. Werner, Some Open Problems in Quantum Information Theory, arXiv:quant-ph/0504166v1 (21 April 2005). Problem 3, “Polynomial entanglement invariants”, p. 18, third bullet under “But we may add some further, closely related problems”, including the dimension-dependent variant in its last sentence.

## Definitions and assumptions

    A density operator is a positive semidefinite operator of trace one. Invariance means that $f((U_A\otimes U_B)\rho(U_A\otimes U_B)^*)=f(\rho)$ for every density operator $\rho$ and all unitaries $U_A\in U(m)$ and $U_B\in U(n)$. Here $(\cdot)^*$ denotes the adjoint. A density operator is separable if it can be written as a finite sum $\rho=\sum_{i=1}^k A_i\otimes B_i$, where each $A_i$ and $B_i$ is positive semidefinite on the corresponding local space.
