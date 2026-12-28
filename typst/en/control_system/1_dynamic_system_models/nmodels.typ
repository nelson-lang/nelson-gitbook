#import "../nelson_help.typ": *

= nmodels <control_system:1_dynamic_system_models.nmodels>

Number of models.

== Syntax

- #raw("n = nmodels(sys)");

== Input argument

/ sys: a LTI model.

== Output argument

/ n: number of models.

== Description

#strong[nmodels(sys)]; returns the number of models of the array #strong[sys];, or 1 for a single model.


== Example

``````matlab
n = nmodels(stack(1, tf(1, [1 1]), tf(2, [1 2])))
``````


== See also

#nlink(<control_system:1_dynamic_system_models.order>)[order];, #nlink(<control_system:1_dynamic_system_models.islti>)[islti];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
