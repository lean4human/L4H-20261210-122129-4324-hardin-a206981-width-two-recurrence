# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s width-two binary array recurrence and generating function (OEIS A206981)

## Original statement

    For each positive integer $n$, let $a(n)$ be the number of $n\times 2$ arrays with entries in $\{0,1\}$ that avoid both patterns $010$ and $101$. A pattern occurs when three consecutive cells in a row, column, diagonal or antidiagonal have those entries in order.
    
    Prove Hardin’s empirical recurrence
    $$
    a(n)=2a(n-1)+2a(n-2)-a(n-3)\qquad(n\ge 4)
    $$
    and the ordinary generating function identity
    $$
    G(X)=\sum_{n\ge 1}a(n)X^n
    =\frac{-4X(-1-2X+X^2)}{(1+X)(X^2-3X+1)}.
    $$
    The latter is an identity in $\mathbb{Z}[[X]]$. Equivalently,
    $$
    G(X)(1-2X-2X^2+X^3)=4X+8X^2-4X^3.
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A206981 (2012), revision 17, NAME, OFFSET and the first FORMULA paragraph.

## Definitions and assumptions

    The arrays are ordinary rectangles. All three cells of a pattern lie inside the rectangle, with no wraparound. The recurrence is an equality in the integers. The generating series starts at index $1$ and its degree-zero coefficient is $0$. The denominator has degree-zero coefficient $1$ and is invertible in $\mathbb{Z}[[X]]$.
