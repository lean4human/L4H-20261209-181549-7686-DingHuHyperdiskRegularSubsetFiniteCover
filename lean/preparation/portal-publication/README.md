# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Finite hyperdisk covers of regular subsets (Ding–Hu)

## Original statement

    For every finite-dimensional complex Hilbert space $\mathcal H$, every hyperdisk $S$ in $\mathcal H$, and every regular subset $C$ of $S$, can $C$ be covered by finitely many hyperdisks $H_1,\ldots,H_k$ contained in $C$?
    
    $$H_i\subseteq C\quad(1\le i\le k),\qquad C=\bigcup_{i=1}^{k}H_i.$$

## Source or original work

    Feng Ding and Xueyuan Hu, Masking quantum information on hyperdisks, Phys. Rev. A 102, 042404 (2020), DOI 10.1103/PhysRevA.102.042404, arXiv:1909.11256v3. §V, Conclusion, printed p. 8 (PDF p. 8), the second open question in the final paragraph, beginning “A related open question is whether a regular subset of a hyperdisk …”.

## Definitions and assumptions

    Represent pure states by unit vectors, retaining all global phases. A set $S$ of unit vectors is a hyperdisk if there is an orthonormal basis $(\phi_j)_{j=1}^m$ of $\operatorname{span}_{\mathbb C}(S)$ and fixed positive numbers $r_1,\ldots,r_m$ such that the following equality holds.
    
    $$S=\{\psi\in\mathcal H\mid\|\psi\|=1,\ |\langle\phi_j,\psi\rangle|=r_j\quad(j=1,\ldots,m)\}$$
    
    A subset $C$ of a hyperdisk $S$ is regular if $C=\operatorname{span}_{\mathbb C}(C)\cap S$. The empty family is allowed, with empty union.
