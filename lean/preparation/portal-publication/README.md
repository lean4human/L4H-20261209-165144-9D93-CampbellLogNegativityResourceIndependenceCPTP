# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Campbell’s question on resource independence of log-negativity entangling capacity for CPTP maps

## Original statement

    Let $H_A$ and $H_B$ be finite-dimensional complex Hilbert spaces and let $\Lambda$ be a completely positive trace-preserving (CPTP) map on the operators on $H_A\otimes H_B$. For each pair of finite-dimensional local ancillas $A',B'$, write $\widehat\Lambda=\Lambda\otimes\mathrm{id}_{A'B'}$, with systems ordered across the cut $AA':BB'$. For a density matrix $\rho$ on these four systems set
    $$E_{\mathrm{LN}}(\rho)=\log_2\!\left\|\rho^{\Gamma_{BB'}}\right\|_1,$$
    where $\Gamma_{BB'}$ is partial transposition on Bob’s side and $\|X\|_1=\operatorname{Tr}\sqrt{X^\dagger X}$.
    
    Let $\mathcal S_{AA':BB'}$ be the convex hull of product density matrices across this cut, and let $\mathcal D_{AA'BB'}$ be all density matrices on the four systems. Define the unassisted and assisted capacities by
    $$E_{\mathrm{LN}}(\Lambda)=\sup_{A',B',\ \sigma\in\mathcal S_{AA':BB'}} E_{\mathrm{LN}}(\widehat\Lambda(\sigma)),$$
    $$E_{\mathrm{LN}}^{D}(\Lambda)=\sup_{A',B',\ \rho\in\mathcal D_{AA'BB'}}\left(E_{\mathrm{LN}}(\widehat\Lambda(\rho))-E_{\mathrm{LN}}(\rho)\right).$$
    Does $E_{\mathrm{LN}}^{D}(\Lambda)=E_{\mathrm{LN}}(\Lambda)$ hold for every such $\Lambda$?

## Source or original work

    Earl T. Campbell, Optimal Entangling Capacity of Dynamical Processes, Physical Review A 82, 042314 (2010), DOI 10.1103/PhysRevA.82.042314, arXiv:1007.1445v2 (23 September 2010). Section VII, p. 7, explicitly asks about all CPTP maps. Section I, p. 2, Eqs. (1)–(2) and (4)–(5), and the logarithmic rescaling following Eq. (6) give the capacities and the base-two log-negativity. Theorem 3, pp. 6–7, establishes resource independence for basic unitaries, including two-qubit gates.

## Definitions and assumptions

    The input and output use the same target spaces $H_A$ and $H_B$. The finite Kraus family satisfies $\sum_k K_k^\dagger K_k=I$. Both suprema range over all finite local ancilla dimensions, with the identity action on the ancillas and the same cut $AA':BB'$ for inputs and outputs.
