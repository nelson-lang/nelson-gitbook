#import "nelson_help.typ": *

= betaincinv <special_functions:betaincinv>

Inverse of the regularized incomplete beta function.

== Syntax

- #raw("X = betaincinv(Y, Z, W)");
- #raw("X = betaincinv(Y, Z, W, type)");

== Input argument

/ Y: probabilities in \[0, 1\]: a real single or double array.
/ Z: a real nonnegative array, or a scalar.
/ W: a real nonnegative array, or a scalar.
/ type: #strong['lower']; (default) or #strong['upper'];.

== Output argument

/ X: values in \[0, 1\] such that #strong[betainc(X, Z, W, type) \= Y];.

== Description

#strong[X \= betaincinv(Y, Z, W)]; returns #strong[X]; such that #strong[betainc(X, Z, W) \= Y];. With #strong['upper'];, #strong[X]; solves #strong[betainc(X, Z, W, 'upper') \= Y];.

 The inputs must have the same size, or be scalars. #strong[betaincinv(0, Z, W)]; is #strong[0]; and #strong[betaincinv(1, Z, W)]; is #strong[1];.

 Newton iterations on the logit #strong[log(X \/ (1 - X))]; start from the best of three approximations and stay inside a bracket narrowed by bisection.


== Example

``````matlab
x = betaincinv([0.1 0.5 0.9], 2, 3)
betainc(x, 2, 3)
``````


== See also

#nlink(<special_functions:betainc>)[betainc];, #nlink(<special_functions:gammaincinv>)[gammaincinv];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
