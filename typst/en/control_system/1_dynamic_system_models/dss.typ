#import "../nelson_help.typ": *

= dss <control_system:1_dynamic_system_models.dss>

Descriptor state-space model.

== Syntax

- #raw("sys = dss(A, B, C, D, E)");
- #raw("sys = dss(A, B, C, D, E, Ts)");
- #raw("sys = dss(..., name, value)");

== Input argument

/ A, B, C, D: matrices of the model.
/ E: matrix with the same size as A. It can be singular.
/ Ts: sample time.
/ name, value: properties of the model.

== Output argument

/ sys: a #strong[ss]; model.

== Description

#strong[dss]; creates the model #strong[E dx\/dt \= A x + B u];, #strong[y \= C x + D u];. In discrete time, #strong[dx\/dt]; is the next state.


== Example

``````matlab
sys = dss(-1, 2, 3, 0, 5)
pole(sys)
``````


== See also

#nlink(<control_system:1_dynamic_system_models.ss>)[ss];, #nlink(<control_system:1_dynamic_system_models.isproper>)[isproper];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
