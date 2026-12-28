#import "../nelson_help.typ": *

= order <control_system:1_dynamic_system_models.order>

Number of states of a model.

== Syntax

- #raw("n = order(sys)");

== Input argument

/ sys: a LTI model.

== Output argument

/ n: number of states.

== Description

#strong[order(sys)]; returns the number of states of the model #strong[sys];. For a #strong[tf]; or #strong[zpk]; model, it is the number of states after conversion with #strong[ss];.

 Time delays are not counted.


== Example

``````matlab
sys = tf(1, [1 2 3]);
n = order(sys)
``````


== See also

#nlink(<control_system:1_dynamic_system_models.ss>)[ss];, #nlink(<control_system:1_dynamic_system_models.minreal>)[minreal];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
