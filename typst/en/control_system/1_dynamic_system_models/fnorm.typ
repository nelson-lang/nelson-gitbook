#import "../nelson_help.typ": *

= fnorm <control_system:1_dynamic_system_models.fnorm>

Norm of a frequency response at each frequency.

== Syntax

- #raw("g = fnorm(f)");

== Input argument

/ f: frd model.

== Output argument

/ g: frd model with one input and one output.

== Description

#strong[fnorm]; returns the largest singular value of the response at each frequency.


== Example

``````matlab
f = frd(cat(3, [3 0; 0 4], [1 0; 0 2]), [1 2]);
g = fnorm(f)
``````


== See also

#nlink(<control_system:1_dynamic_system_models.frd>)[frd];, #nlink(<control_system:3_linear_analysis.sigma>)[sigma];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
