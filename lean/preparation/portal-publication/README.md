# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s generating-function conjecture for the hexavalent kisrhombille coordination sequence

## Original statement

    Let $G$ be the graph of the kisrhombille tiling, the dual of the $4.6.12$ tiling. Its nodes correspond to the vertices, edges, and triangular faces of the triangular lattice. Two distinct nodes are adjacent when one of the corresponding simplices is a face of the other. This includes incidence between a lattice vertex and a triangular face. Fix a hexavalent node $r$, corresponding to the barycenter of a triangular face. For every integer $n\ge 0$, let $a(n)$ count the nodes whose shortest-path distance from $r$ is exactly $n$. Barker proposed the following identity for the ordinary generating function.
    
    $$\sum_{n\ge 0} a(n)x^n = \frac{1+6x+22x^2+6x^3+x^4}{(1-x)^2(1+x)^2}$$

## Source or original work

    N. J. A. Sloane, The On-Line Encyclopedia of Integer Sequences, A298038, “Coordination sequence of Dual(4.6.12) tiling with respect to a hexavalent node” (22 January 2018). Generating-function conjecture by Colin Barker (3 April 2020). Bibkey sloane2018a298038. OEIS A298038, revision 45. NAME identifies the hexavalent root and OFFSET starts at zero. FORMULA, the first line (“G.f.”) in the conjecture block by Colin Barker dated 3 April 2020. https://oeis.org/A298038

## Definitions and assumptions

    Use integer coordinates in a lattice basis of two unit vectors forming a $60^\circ$ angle. The allowed edge directions are represented by $(1,0)$, $(0,1)$ and $(-1,1)$. By symmetry the root face can be chosen with vertices $(0,0)$, $(1,0)$ and $(0,1)$. The sum starts at $n=0$, with $a(0)=1$. It is an identity in $\mathbb{Z}[[x]]$. The denominator is $(1-x^2)^2$, which has constant term $1$, so the identity is equivalent to the one obtained by multiplying through by that denominator.
