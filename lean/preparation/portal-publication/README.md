# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Labelled momenta: the determinant suffices, and at most three momenta are achiral

## Original statement

    Let momenta be forward-causal ($x\in V_+$) and have no permutation symmetry, so $e$ is chiral iff $\Lambda e\ne\mathcal Pe$ for all $\Lambda\in SO^+(1,3)$ (acting on each momentum). Let $D(e)=\det[p\ q\ a\ b]$ (momenta as columns). (i) $D$ is continuous, $D(\Lambda e)=D(e)$ for $\Lambda\in SO^+(1,3)$, $D(\mathcal Pe)=-D(e)$, and $D(e)\ne0$ for every chiral $e\in V_+^4$. So $D$ is a sufficient single continuous variable. (ii) For $k\le3$ and every $e\in V_+^k$ there is $\Lambda\in SO^+(1,3)$ with $\Lambda e=\mathcal Pe$; every such event is achiral.

## Source or original work

    Mathesis: chiral-event-parity-minimality, version 2.
    Original manuscript: https://github.com/mathesis-papers/10.5281-zenodo.23934999-the-2-9-conjecture-of-lester-haddadin-and-gripaios-arxiv-2008-05206v6-three/blob/113ea768afbf33e2e6eb705a04509c16c222b4aa/versions/v2/manuscript/note.tex
    Statement location: quote_1: bytes 12521..12726 sha256 2e3daef002fa2ce50005ac2ef8263d9f3c447591abceab74559112bfd205d64a
    Mathesis target: mathesis-papers/10.5281-zenodo.23934999-the-2-9-conjecture-of-lester-haddadin-and-gripaios-arxiv-2008-05206v6-three/direct-169780dd23e245ef94819964
    Source SHA-256: f05266dc2f52003897185076ab586213943746d819f2b869f3d82e573a7ed5f1
    Target SHA-256: 36423f71b4a1fa400721d497fa2e3a0033144d2cb659e15e4a2fb81794b2e19c
    Public package SHA-256: 18559bae616ac254065e47e5855d45cdf058df6857ade82e7f5af495a7730af5

## Definitions and assumptions

    definitions: Forward-causal: $x\in V_+$ ($x^0\ge0$, $x^2\ge0$). With no permutation symmetry, $e$ is chiral iff $\Lambda e\ne\mathcal Pe$ for all $\Lambda\in SO^+(1,3)$ (acting componentwise). $D(e)=\det[p\ q\ a\ b]$, the determinant of the $4\times4$ matrix with the momenta as columns.
    
    domains: $e\in(\mathbb R^4)^4$ with all momenta in $V_+$; for the second part $e\in(\mathbb R^4)^k$, $k\le3$, all momenta in $V_+$.
    
    quantifiers: (i) $D$ is continuous, for all $e$ and $\Lambda\in SO^+(1,3)$ $D(\Lambda e)=D(e)$, for all $e$ $D(\mathcal Pe)=-D(e)$, and for all $e\in V_+^4$ chiral, $D(e)\ne0$. (ii) For all $k\le3$ and all $e\in V_+^k$, there exists $\Lambda\in SO^+(1,3)$ with $\Lambda e=\mathcal Pe$.
    
    assumptions: Momenta forward-causal; no permutation symmetry.
    
    boundaries: $k=0$ (empty event) and zero momenta included; events on a single null ray included.
    
    nonvacuity: Chiral labelled events exist (e.g. $e_v$, whose determinant is nonzero); $V_+^k$ is nonempty.
    
    prerequisites: Multiplicativity of determinants; existence of a spacelike vector orthogonal to a ≤3-dimensional span containing a timelike vector; reflection arguments.
