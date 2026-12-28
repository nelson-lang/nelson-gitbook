#import "nelson_help.typ": *

= dmperm <sparse:dmperm>

Dulmage-Mendelsohn decomposition.

== Syntax

- #raw("p = dmperm(A)");
- #raw("[p, q, r, s, cc, rr] = dmperm(A)");

== Input argument

/ A: full or sparse matrix, floating-point or logical.

== Output argument

/ p: with one output, p(j) is the row matched with column j, or 0. Otherwise, row permutation.
/ q: column permutation.
/ r, s: limits of the blocks: block k is A(p(r(k):r(k+1)-1), q(s(k):s(k+1)-1)).
/ cc, rr: limits of the coarse blocks.

== Description

#strong[dmperm]; permutes the rows and columns of A so that A(p, q) is block upper triangular. Only the position of the nonzero elements is used.


== Example

``````matlab
A = [1 0 1; 0 1 0; 1 0 1];
[p, q, r, s] = dmperm(A);
A(p, q)
``````


== See also

#nlink(<sparse:sprank>)[sprank];, #nlink(<sparse:symrcm>)[symrcm];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
