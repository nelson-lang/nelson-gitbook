#import "nelson_help.typ": *

= sprandsym <sparse:sprandsym>

Random sparse symmetric matrix.

== Syntax

- #raw("R = sprandsym(S)");
- #raw("R = sprandsym(n, density)");
- #raw("R = sprandsym(n, density, rc)");
- #raw("R = sprandsym(n, density, rc, kind)");

== Input argument

/ n: size of the matrix.
/ density: approximate fraction of nonzero values, in \[0, 1\].
/ S: a square matrix whose lower triangle gives the sparsity pattern.
/ rc: reciprocal condition number in (0, 1\], or a vector of n positive eigenvalues.
/ kind: #strong[1]; (default) or #strong[2];.

== Output argument

/ R: a sparse symmetric matrix.

== Description

#strong[R \= sprandsym(S)]; returns a symmetric matrix with the pattern of the lower triangle of #strong[S]; (mirrored) and normally distributed values.

 #strong[R \= sprandsym(n, density)]; returns an n-by-n symmetric matrix with about #strong[density \* n^2]; normally distributed nonzero values.

 #strong[R \= sprandsym(n, density, rc)]; returns a positive definite matrix with reciprocal condition number #strong[rc];: eigenvalues are spaced geometrically between #strong[rc]; and 1 and mixed with random plane rotations until the density is reached.


== Example

``````matlab
R = sprandsym(6, 0.3);
issymmetric(R)
R = sprandsym(10, 0.2, 1e-2);
cond(full(R))
``````


== See also

#nlink(<sparse:sprandn>)[sprandn];, #nlink(<sparse:sprand>)[sprand];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
