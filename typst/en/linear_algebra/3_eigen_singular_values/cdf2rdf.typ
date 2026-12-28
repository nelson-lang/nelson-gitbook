#import "../nelson_help.typ": *

= cdf2rdf <linear_algebra:3_eigen_singular_values.cdf2rdf>

Convert complex diagonal form to real block diagonal form.

== Syntax

- #raw("[Vr, Dr] = cdf2rdf(V, D)");

== Input argument

/ V: eigenvector matrix, as returned by #strong[eig];.
/ D: diagonal eigenvalue matrix of a real matrix, as returned by #strong[eig];.

== Output argument

/ Vr: real matrix of vectors.
/ Dr: real block diagonal matrix.

== Description

#strong[\[Vr, Dr\] \= cdf2rdf(V, D)]; replaces each complex conjugate pair #strong[a + bi];, #strong[a - bi]; on the diagonal of #strong[D]; by the real block #strong[\[a b; -b a\]];. The two matching columns of #strong[V]; become #strong[sqrt(2)]; times the real and imaginary parts of the first one.

 Real eigenvalues and their vectors are kept, and #strong[A \* Vr \= Vr \* Dr]; still holds.


== Example

``````matlab
A = [1 2 0; -2 1 0; 0 0 3];
[V, D] = eig(A);
[Vr, Dr] = cdf2rdf(V, D)
norm(A * Vr - Vr * Dr)
``````


== See also

#nlink(<linear_algebra:3_eigen_singular_values.eig>)[eig];, #nlink(<linear_algebra:3_eigen_singular_values.rsf2csf>)[rsf2csf];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
