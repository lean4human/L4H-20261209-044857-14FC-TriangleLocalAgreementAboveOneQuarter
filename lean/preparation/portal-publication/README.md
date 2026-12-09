# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fully symmetric triangle-local agreement above one quarter (Bäumer et al., §V)

## Original statement

    Does there exist a triangle-local, fully symmetric joint distribution $p$ with four outcomes per party such that $p(A=B=C)=\sum_{k=1}^4 p(k,k,k)>\frac14$?

## Source or original work

    Elisa Bäumer, Victor Gitton, Tamás Kriváchy, Nicolas Gisin, and Renato Renner, Exploring the Local Landscape in the Triangle Network, arXiv:2405.08939v1 (14 May 2024). §V, p. 8, the paragraph explicitly labeled “Open Problem”. See §II.A.1, p. 2, Eq. (1) and §II.C, pp. 3–4, Eq. (3) for the setup and symmetry.

## Definitions and assumptions

    Alice, Bob, and Charlie have outcomes in the same four-element set $O=\{1,2,3,4\}$. The three source variables $\alpha,\beta,\gamma$ are independent and uniform on $[0,1]$.
    
    Triangle locality means there are measurable conditional probability kernels $p_A,p_B,p_C$ on $O$. For each pair of source values, the four probabilities of each kernel are nonnegative and sum to one. For every $a,b,c\in O$,
    $$p(a,b,c)=\int_{[0,1]^3}p_A(a\mid\beta,\gamma)\,p_B(b\mid\gamma,\alpha)\,p_C(c\mid\alpha,\beta)\,d\alpha\,d\beta\,d\gamma.$$
    
    Full symmetry means that $p$ is invariant under every permutation of the three parties and under every permutation of $O$ applied simultaneously to all three outputs.
