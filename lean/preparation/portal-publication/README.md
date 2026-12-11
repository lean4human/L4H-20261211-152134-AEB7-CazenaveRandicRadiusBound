# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cazenave’s Randić index bound in terms of adjacency spectral radius and graph radius

## Original statement

    Let $d_u$ be the degree of vertex $u$. Define the Randić index by $R=\sum_{\{u,v\}\in E(G)}(d_ud_v)^{-1/2}$, counting each unordered edge once. Let $\lambda_1$ be the largest eigenvalue of the ordinary adjacency matrix of $G$, and let $\operatorname{rad}(G)=\min_{v\in V(G)}\max_{w\in V(G)}\operatorname{dist}_G(v,w)$ be its radius. Does every such graph satisfy
    
    $$
    R\leq\lambda_1^{\,1+\operatorname{rad}(G)}
    $$

## Source or original work

    Tristan Cazenave, Lemmas and Conjectures in Spectral Graph Theory, arXiv:2611.03879v2, December 5, 2026. Section Two, Table One, row thirty-nine. Section One, Setting and notation, gives the graph conventions and defines the invariants.

## Definitions and assumptions

    The graph $G$ is finite, simple, undirected and connected, with at least two vertices.
