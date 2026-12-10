# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s generating-function conjecture for two-column arrays (OEIS A233123)

## Original statement

    For each integer $n\ge 1$, let $a(n)$ count the $n\times 2$ arrays with entries in $\{0,1,2,3,4,5\}$ satisfying the following conditions.
    
    - The top-left entry is $0$.
    - Entries in horizontally or vertically adjacent cells are distinct and do not sum to $5$.
    - Reading the cells row by row from left to right and from top to bottom, each occurrence of $2$, $3$, or $4$ has an earlier $1$, and each occurrence of $3$ has an earlier $2$. A colour may be absent.
    
    Prove Barker’s conjecture for the ordinary generating function:
    $$
    \sum_{n\ge 1} a(n)x^n=\frac{x(1-8x)}{(1-4x)(1-12x)}.
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233123 (4 December 2013). Generating-function conjecture contributed by Colin Barker on 19 March 2018. A233123, FORMULA, the G.f. line under “Conjectures from Colin Barker, Mar 19 2018”. NAME and OFFSET specify the arrays and the starting index.

## Definitions and assumptions

    Put $a(0)=0$ and interpret the identity in $\mathbb{Z}[[x]]$. Both denominator factors have constant term $1$, so they are units in that ring.
