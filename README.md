# The refuted genus bound for thrackles

## Original statement

The original claim is that every such thrackle satisfies $m\le n+2g$. A torus example refutes it.

## Source or original work

Cairns and Nikolayevsky proposed this in Conjecture 2. Hernández-Vélez, Kynčl and Salazar refuted it in Theorem 3. The Lean target retains the original assertion for disproof.

## Definitions and assumptions

Draw a finite simple graph with $n$ distinct vertices and $m$ edges on a closed connected orientable surface of genus $g$. Edges are regular smooth simple arcs avoiding vertices in their interiors. Each pair meets exactly once, with distinct tangent lines, including at shared endpoints.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Thrackles

https://raw.githubusercontent.com/edemaine/topp/f351b28cdf824f3863ab526ae230303789cee27f/Problems/P.000030

File SHA-256: d539e9f16a3e7144886dc57e63292962d49ac8dfc55a76e7edc878fcfb80a630

Problem 30, Partial results, genus extension

The conjecture was extended in~\cite{cn-bgt-00}
to the claim that a thrackle on $n$ vertices embedded on a surface
of genus $g$ has at most $n + 2g$ edges.
