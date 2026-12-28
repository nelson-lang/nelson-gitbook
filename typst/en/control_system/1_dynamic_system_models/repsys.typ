#import "../nelson_help.typ": *

= repsys <control_system:1_dynamic_system_models.repsys>

Repeat a model.

== Syntax

- #raw("rsys = repsys(sys, [M, N])");
- #raw("rsys = repsys(sys, N)");
- #raw("rsys = repsys(sys, [M, N, S1, S2, ...])");

== Input argument

/ sys: a LTI model.
/ M, N: numbers of copies along the outputs and the inputs.
/ S1, S2, ...: numbers of copies along the dimensions of the model array.

== Output argument

/ rsys: repeated model.

== Description

#strong[repsys(sys, \[M, N\])]; creates a model with #strong[M x N]; copies of #strong[sys];. #strong[repsys(sys, N)]; is the same as #strong[repsys(sys, \[N, N\])];.


== Example

``````matlab
size(repsys(tf(1, [1 1]), [2 3]))
``````


== See also

#nlink(<control_system:1_dynamic_system_models.stack>)[stack];, #nlink(<control_system:2_model_conversion_interconnection.append>)[append];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
