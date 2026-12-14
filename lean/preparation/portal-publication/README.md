# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gravgaard–Lee Conjecture 2.6 on modulo-one coverage by Lüroth sumsets with a common digit bound

## Original statement

    For every integer $k\ge 2$, does the sumset $L_{\le k}+L_{\ge k}$ cover every residue class modulo one? Equivalently, for every $r\in\mathbb{R}$, do there exist $x\in L_{\le k}$, $y\in L_{\ge k}$ and $m\in\mathbb{Z}$ satisfying the following equality?
    $$r=x+y+m.$$

## Source or original work

    Maiken Gravgaard and Ying Wai Lee, “Decomposition of real numbers into sums of Lüroth sets,” arXiv:2506.12513v2, 17 February 2026. Section 2.1, Conjecture 2.6, printed and PDF page 8. See Sections 1 and 1.2, pages 1–2 and 4–6, for the sumset, congruence, and digit conventions.

## Definitions and assumptions

    For an infinite sequence of integer digits $d_n\ge 2$, its ordinary Lüroth value is given by the following series, with the empty product equal to one.
    $$[d_1,d_2,\ldots]=\sum_{n=1}^{\infty}\frac{1}{d_n\prod_{j=1}^{n-1}d_j(d_j-1)}.$$
    The set $L_{\le k}$ consists of the values with every digit at most $k$. The set $L_{\ge k}$ consists of the values with every digit at least $k$.
