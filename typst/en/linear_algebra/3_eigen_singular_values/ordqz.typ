#import "../nelson_help.typ": *

= ordqz <linear_algebra:3_eigen_singular_values.ordqz>

Reorder the eigenvalues of a generalized Schur decomposition.

== Syntax

- #raw("[AAS, BBS, QS, ZS] = ordqz(AA, BB, Q, Z, select)");
- #raw("[AAS, BBS, QS, ZS] = ordqz(AA, BB, Q, Z, region)");
- #raw("[AAS, BBS, QS, ZS] = ordqz(AA, BB, Q, Z, clusters)");

== Input argument

/ AA, BB, Q, Z: matrices returned by qz.
/ select: logical vector: the selected eigenvalues come first.
/ region: 'lhp', 'rhp' (left or right half-plane), 'udi' or 'udo' (inside or outside the unit disk).
/ clusters: vector of cluster indices: clusters are sorted in descending order.

== Output argument

/ AAS, BBS, QS, ZS: reordered decomposition: QS\*A\*ZS \= AAS and QS\*B\*ZS \= BBS.

== Description

#strong[ordqz]; reorders a generalized Schur decomposition so that the selected eigenvalues are at the top left.


== Example

``````matlab
[AA, BB, Q, Z] = qz([4 1; 0 0.5], eye(2));
[AAS, BBS, QS, ZS] = ordqz(AA, BB, Q, Z, 'udi');
ordeig(AAS, BBS)
``````


== See also

#nlink(<linear_algebra:3_eigen_singular_values.qz>)[qz];, #nlink(<linear_algebra:3_eigen_singular_values.ordeig>)[ordeig];, #nlink(<linear_algebra:3_eigen_singular_values.ordschur>)[ordschur];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
