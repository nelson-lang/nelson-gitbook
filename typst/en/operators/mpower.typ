#import "nelson_help.typ": *

= mpower <operators:mpower>

Matrix power, ^ operator

== Syntax

- #raw("C = mpower(A, B)");
- #raw("C = A ^ B");

== Input argument

/ A: a variable
/ B: a variable

== Output argument

/ C: result of A^B

== Description

#strong[C \= mpower(A, B)]; performs matrix power operation: A^B

 Sparse floating-point square matrices are supported for integer scalar exponents. Double, single, complex double, and complex single sparse matrices keep sparse storage when possible.

 For non-integer scalar exponents, Nelson uses a dense matrix-function fallback when the sparse input class supports it.

 For a dense square #strong[A]; and a non-integer scalar #strong[p];, #strong[A^p]; is computed from the eigen decomposition of #strong[A];: V\*D^p\/V, or V\*D^p\*V' when #strong[A]; is Hermitian. When #strong[A]; is defective (its eigenvectors are singular to working precision), a Schur method (Schur-Padé) is used instead, so #strong[\[2 1; 0 2\]^0.5]; is exact. In that case a real #strong[A]; without negative real eigenvalues gives a real result.

 For a scalar #strong[a]; and a square matrix #strong[B];, #strong[a^B]; is computed from the eigen decomposition of #strong[B];.


== Examples

``````matlab
mpower(3, 4)
3^4
``````

``````matlab
A = sparse(single([1 2; 3 4]));
R = A ^ 2
full(R)
``````


== See also

#nlink(<operators:power>)[power];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [expanded sparse single and complex single matrix power support],
  [2.0.0], [Schur method for non-integer powers of defective matrices],
)

// Author: Allan CORNET
