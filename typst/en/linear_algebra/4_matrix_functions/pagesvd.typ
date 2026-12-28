#import "../nelson_help.typ": *

= pagesvd <linear_algebra:4_matrix_functions.pagesvd>

Page-wise singular value decomposition.

== Syntax

- #raw("S = pagesvd(X)");
- #raw("[U, S, V] = pagesvd(X)");
- #raw("[U, S, V] = pagesvd(X, 'econ')");
- #raw("[...] = pagesvd(..., outputForm)");

== Input argument

/ X: a single or double N-D array.
/ 'econ': economy-size decomposition (#strong[0]; is also accepted).
/ outputForm: #strong['vector']; or #strong['matrix'];: shape of the singular values.

== Output argument

/ S: singular values of each page, as a column (vector form) or a diagonal matrix.
/ U: left singular vectors of each page.
/ V: right singular vectors of each page.

== Description

#strong[S \= pagesvd(X)]; returns the singular values of every page #strong[X(:,:,i)]; in decreasing order, as a column per page.

 #strong[\[U, S, V\] \= pagesvd(X)]; returns the full decomposition #strong[X(:,:,i) \= U(:,:,i) \* S(:,:,i) \* V(:,:,i)'];, with #strong[S]; in matrix form by default.

 With #strong['econ'];, only the first #strong[min(m, n)]; singular vectors are kept. #strong[outputForm]; chooses the vector or the matrix form of #strong[S]; whatever the number of outputs.


== Example

``````matlab
X = cat(3, [4 1; 2 3], [2 0; 1 5]);
S = pagesvd(X)
[U, S, V] = pagesvd(X, 'econ');
``````


== See also

#nlink(<linear_algebra:3_eigen_singular_values.svd>)[svd];, #nlink(<linear_algebra:4_matrix_functions.pagemtimes>)[pagemtimes];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
