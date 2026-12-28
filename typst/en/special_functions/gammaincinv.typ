#import "nelson_help.typ": *

= gammaincinv <special_functions:gammaincinv>

Inverse of the regularized incomplete gamma function.

== Syntax

- #raw("X = gammaincinv(Y, A)");
- #raw("X = gammaincinv(Y, A, type)");

== Input argument

/ Y: probabilities in \[0, 1\]: a real single or double array.
/ A: a real nonnegative array of the size of #strong[Y];, or a scalar.
/ type: #strong['lower']; (default) or #strong['upper'];.

== Output argument

/ X: values such that #strong[gammainc(X, A, type) \= Y];.

== Description

#strong[X \= gammaincinv(Y, A)]; returns #strong[X]; such that #strong[gammainc(X, A) \= Y];. With #strong['upper'];, #strong[X]; solves #strong[gammainc(X, A, 'upper') \= Y];, which keeps full accuracy for small upper tail probabilities.

 #strong[Y]; and #strong[A]; must have the same size, or one of them is a scalar. #strong[gammaincinv(0, A)]; is #strong[0]; and #strong[gammaincinv(1, A)]; is #strong[Inf];.

 Newton iterations on #strong[log(X)]; start from the best of three approximations and stay inside a bracket narrowed by bisection.


== Example

``````matlab
x = gammaincinv([0.1 0.5 0.9], 2)
gammainc(x, 2)
``````


== See also

#nlink(<special_functions:gammainc>)[gammainc];, #nlink(<special_functions:betaincinv>)[betaincinv];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
