#import "../nelson_help.typ": *

= ordschur <linear_algebra:3_eigen_singular_values.ordschur>

Reorder the eigenvalues of a Schur decomposition.

== Syntax

- #raw("[US, TS] = ordschur(U, T, select)");
- #raw("[US, TS] = ordschur(U, T, region)");
- #raw("[US, TS] = ordschur(U, T, clusters)");

== Input argument

/ U, T: matrices returned by schur.
/ select: logical vector: the selected eigenvalues come first.
/ region: 'lhp', 'rhp' (left or right half-plane), 'udi' or 'udo' (inside or outside the unit disk).
/ clusters: vector of cluster indices: clusters are sorted in descending order.

== Output argument

/ US, TS: reordered decomposition: US\*TS\*US' \= U\*T\*U'.

== Description

#strong[ordschur]; reorders a Schur decomposition so that the selected eigenvalues are at the top left of TS.


== Example

``````matlab
A = [1 2; 3 -4];
[U, T] = schur(A);
[US, TS] = ordschur(U, T, 'rhp');
ordeig(TS)
norm(US * TS * US' - A)
``````


== See also

#nlink(<linear_algebra:3_eigen_singular_values.schur>)[schur];, #nlink(<linear_algebra:3_eigen_singular_values.ordeig>)[ordeig];, #nlink(<linear_algebra:3_eigen_singular_values.ordqz>)[ordqz];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
