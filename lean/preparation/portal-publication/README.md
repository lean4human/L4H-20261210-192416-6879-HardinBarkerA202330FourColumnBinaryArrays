# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin and Barker’s counting formulas for four-column binary arrays (OEIS A202330)

## Original statement

    For each integer $n\ge 1$, let $a_n$ be the number of $(n+1)\times 4$ binary arrays in which the two-bit windows in each row are nondecreasing from left to right and the two-bit windows in each column are nondecreasing from top to bottom. A window $(u,v)$ has the integer value $2u+v$, so every consecutive triple $(u,v,w)$ in either direction must satisfy $2u+v\le 2v+w$.
    
    Do the following three identities hold? The generating-function identity is in the ring of formal power series $\mathbb{Q}[[x]]$.
    
    $$
    12a_n=n^4+16n^3+83n^2+176n+156\qquad(n\ge 1).
    $$
    
    $$
    \sum_{n\ge 1}a_n x^n=\frac{x(36-98x+112x^2-61x^3+13x^4)}{(1-x)^5}.
    $$
    
    $$
    a_n=5a_{n-1}-10a_{n-2}+10a_{n-3}-5a_{n-4}+a_{n-5}\qquad(n\ge 6).
    $$

## Source or original work

    R. H. Hardin and Colin Barker, OEIS A202330, revision 8 (27 May 2018), NAME, OFFSET and FORMULA. Hardin created the entry on 17 December 2011.

## Definitions and assumptions

    Every entry belongs to $\{0,1\}$. Rows and columns are labeled. Each comparison uses three adjacent cells within the boundary. The sequence starts at index $1$, so the coefficient of $x^0$ in the series is zero. The recurrence is an equality of integers.
