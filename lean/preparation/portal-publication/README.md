# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Interlacing of consecutive noncrossing partition lattice Chow polynomials

## Original statement

    For every integer $n\ge 1$, does the Chow polynomial $C_n(t)=H_{\mathrm{NC}_{n+1}}(t)$ interlace $C_{n+1}(t)=H_{\mathrm{NC}_{n+2}}(t)$?
    
    More explicitly, can the real roots of $C_n$ and $C_{n+1}$, counted with multiplicity, be listed in nonincreasing order as $\alpha_1,\ldots,\alpha_{n-1}$ and $\beta_1,\ldots,\beta_n$ with
    $$
    \beta_{i+1}\le \alpha_i\le\beta_i
    \qquad (1\le i\le n-1)?
    $$
    The inequalities are weak. For $n=1$, the list of $\alpha_i$ is empty and the inequalities are vacuous.

## Source or original work

    Per Alexandersson, Real-rootedness and interlacing for parking functions and Chow polynomials, arXiv:2609.05131v2, 23 September 2026. Problem 10.1 in Section 10, page 17.

## Definitions and assumptions

    Write $[m]=\{1,\ldots,m\}$, and let $\mathrm{NC}_m$ be the lattice of noncrossing partitions of $[m]$. A Smirnov word is a word with no equal adjacent letters. For a word $w=(w_1,\ldots,w_n)$, let $\operatorname{des}(w)=|\{i:1\le i<n,\ w_i>w_{i+1}\}|$. Equation (1) gives
    $$
    C_n(t)=\frac{1}{n+1}\sum_{\substack{w\in[n+1]^n\\ w_i\ne w_{i+1}\ (1\le i<n)}} t^{\operatorname{des}(w)} .
    $$
    The words with $n-1$ descents are precisely the strictly decreasing words. Each omits one letter of $[n+1]$, so $C_n$ is monic of degree $n-1$. In particular, $C_1(t)=1$ and $C_2(t)=1+t$.
