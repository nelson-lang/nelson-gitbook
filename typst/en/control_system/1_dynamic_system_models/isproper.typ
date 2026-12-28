#import "../nelson_help.typ": *

= isproper <control_system:1_dynamic_system_models.isproper>

Check if a model is proper.

== Syntax

- #raw("res = isproper(sys)");
- #raw("[res, sysr] = isproper(sys)");

== Input argument

/ sys: a LTI model.

== Output argument

/ res: true if the model is proper.
/ sysr: same model, without the algebraic states of a descriptor model.

== Description

A model is proper when no numerator has a higher degree than its denominator.


== Example

``````matlab
isproper(tf([1 2], [1 3]))
isproper(tf([1 2 3], [1 3]))
``````


== See also

#nlink(<control_system:1_dynamic_system_models.dss>)[dss];, #nlink(<control_system:1_dynamic_system_models.order>)[order];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
