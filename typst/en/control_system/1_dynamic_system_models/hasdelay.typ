#import "../nelson_help.typ": *

= hasdelay <control_system:1_dynamic_system_models.hasdelay>

Check if a model has time delays.

== Syntax

- #raw("res = hasdelay(sys)");

== Input argument

/ sys: a LTI model.

== Output argument

/ res: true if the model has an input, output, channel, or internal delay.

== Description

For an array of models, #strong[res]; is true if at least one model has a delay.


== Example

``````matlab
hasdelay(tf(1, [1 1], 'InputDelay', 2))
hasdelay(tf(1, [1 1]))
``````


== See also

#nlink(<control_system:1_dynamic_system_models.hasInternalDelay>)[hasInternalDelay];, #nlink(<control_system:1_dynamic_system_models.totaldelay>)[totaldelay];, #nlink(<control_system:2_model_conversion_interconnection.absorbDelay>)[absorbDelay];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
