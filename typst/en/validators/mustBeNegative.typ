#import "nelson_help.typ": *

= mustBeNegative <validators:mustBeNegative>

Checks that value is negative or raise an error.

== Syntax

- #raw("mustBeNegative(var)");
- #raw("mustBeNegative(var, argPosition)");
- #raw("C++: void mustBeNegative(const ArrayOfVector& args, int argPosition)");

== Input argument

/ var: a variable: all supported types and classes that implement isnumeric, islogical, all, isreal, and lt methods.
/ argPosition: a positive integer value: Position of input argument.

== Description

#strong[mustBeNegative]; checks that value is negative or raise an error.

 The value is compared with 0 by the #strong[\<]; operator (#strong[lt];), so any type that implements it is accepted (char, duration, ...): there is no numeric, logical or real restriction. Add #strong[mustBeNumericOrLogical]; and #strong[mustBeReal]; to keep one. Empty values are accepted.


== Example

``````matlab
mustBeNegative(-1)
mustBeNegative(1)
``````


== See also

#nlink(<validators:mustBePositive>)[mustBePositive];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [any type that implements the comparison is accepted.],
)

// Author: Allan CORNET
