# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fiol–Martínez-Montoya–Rios Fukelman Conjecture 1 on the Lee–Yang property for trees

## Original statement

    For a spin assignment $\sigma$, let $e_{\pm}(\sigma)$ be the number of edges whose endpoints have opposite spins. Form the polynomial
    
    $$
    P_{T,n,\rho}(\tau,x)=
    \sum_{k\in K_n}\rho(k)
    \sum_{\sigma:V\to\{\uparrow,\downarrow\}}
    \tau^{e_{\pm}(\sigma)}x^{\sum_{v:\,\sigma(v)=\uparrow}m_v(k)}.
    $$
    
    The conjecture asserts that for every choice of the data above, every complex zero $z$ of $P_{T,n,\rho}(\tau,x)$ satisfies $|z|=1$.

## Source or original work

    Bartomeu Fiol, Jairo Martínez-Montoya and Alan Rios Fukelman, The planar limit of N=2 superconformal quiver theories, arXiv:2006.06379v2 (15 June 2020), JHEP 08 (2020) 161, DOI 10.1007/JHEP08(2020)161. §2.2, Conjecture 1, printed p. 14 (PDF p. 15). Tree and split definitions and equations (2.29)–(2.30) on printed p. 13.

## Definitions and assumptions

    Let $T$ be a finite tree with vertex set $V$ and edge set $E$. Choose an orientation of each edge for specifying its two parts. Fix an integer $n_i\ge 2$ for every edge $i$. Write $K_n=\prod_{i\in E}\{1,\ldots,n_i-1\}$ for the set of admissible split configurations. For $k\in K_n$, put $k_i$ at the source and $n_i-k_i$ at the target of edge $i$, and let $m_v(k)$ be the sum of the parts at vertex $v$. Let $\rho:K_n\to\mathbb R_{>0}$ be an arbitrary joint weight, and let $\tau$ be real with $-1\le\tau\le 1$. The conjecture states that the totals are positive integers. The bound $n_i\ge 2$ makes the split range in equation (2.30) nonempty on each edge.
