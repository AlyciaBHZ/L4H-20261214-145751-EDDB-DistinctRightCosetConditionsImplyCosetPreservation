# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ateş’s question on right coset preservation by output maps

## Original statement

    Under the assumptions below, must the family preserve the right cosets? Writing $\kappa=\theta_{x_H}$, this asks whether $\kappa(u)\in Hu$ for every $u\in G$. Equivalently, must the family satisfy condition (H1) of Theorem 6.6, namely
    $$
    \theta_x(u)u^{-1}\in\operatorname{core}_G(H)=\bigcap_{b\in G} b^{-1}Hb
    \qquad\text{for all } x\in X,\ u\in G?
    $$

## Source or original work

    Fırat Ateş (2026), Relations among coset generators in Zappa–Szép products, arXiv version one. Page thirty-three, section seven, problem seven dot three.

## Definitions and assumptions

    Let $G$ be a group and $H\le G$ a subgroup of finite index $m=[G:H]\ge 2$. Take one state $x_{Ha}$ for each right coset $Ha$, and let $X$ be the set of states. Each output map $\theta_x\colon G\to G$ is a bijection. The family is admissible, meaning that
    $$
    \theta_{x_{Ha}}(uv)=\theta_{x_{Ha}}(u)\,\theta_{x_{Hau}}(v)
    \qquad\text{for all } a,u,v\in G.
    $$
    Suppose the output maps commute pairwise under composition and satisfy
    $$
    \theta_{x_{Ha}}(u)u^{-1}\in b^{-1}Hb
    \qquad\text{for all } a,u,b\in G\text{ with }Hb\ne Ha.
    $$
