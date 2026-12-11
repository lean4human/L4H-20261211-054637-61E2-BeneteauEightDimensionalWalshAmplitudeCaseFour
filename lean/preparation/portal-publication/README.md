# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Eight-dimensional quadratic APN amplitude distribution, case four

## Original statement

    Let $X=\mathbb F_2^8$. Does there exist a quadratic APN map $F:X\to X$ with amplitude distribution $[0^{222},2^{20},4^{13}]$?
    
    Precisely, among the nonzero component indices $b\in X$, the amplitude $A_F(b)$ must be $16$ for exactly $222$ indices, $32$ for exactly $20$ indices, and $64$ for exactly $13$ indices, with no other amplitude. This is the case $i=4$ in the original question, which asks about the distributions $[0^{238-4i},2^{5i},4^{17-i}]$ for $1\le i\le 12$.

## Source or original work

    Sophie Hannah Bénéteau, Nicolas Goluboff, Lukas Kölsch and Divyesh Vaghasiya, On the Walsh spectra of quadratic APN functions, version three, 17 May 2026. Section Six, Open Problem Six dot One, page thirteen, case four of the index in the stated amplitude distribution. Theorem Four dot Five on page twelve and Definitions One dot One through One dot Three on pages one and two provide the context and definitions.

## Definitions and assumptions

    Write $X=\mathbb F_2^8$ with its usual dot product. A map $F:X\to X$ is quadratic when every coordinate function has Boolean degree at most two, equivalently when
    $$B_F(x,y)=F(x+y)+F(x)+F(y)+F(0)$$
    is bilinear over $\mathbb F_2$. It is almost perfect nonlinear (APN) if for every $a\in X\setminus\{0\}$ and every $z\in X$,
    $$\left|\{x\in X:F(x+a)+F(x)=z\}\right|\le 2.$$
    For a nonzero component index $b\in X$, put
    $$W_F(b,a)=\sum_{x\in X}(-1)^{b\cdot F(x)+a\cdot x},\qquad A_F(b)=\max_{a\in X}|W_F(b,a)|.$$
    The exponent is the bit obtained by arithmetic in $\mathbb F_2$, interpreted as zero or one. In the paper's amplitude distribution notation, an index $r$ denotes component amplitude $2^{(8+r)/2}$ and the exponent on that index gives its multiplicity among the nonzero component indices.
