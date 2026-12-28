#import "../nelson_help.typ": *

= hasInternalDelay <control_system:1_dynamic_system_models.hasInternalDelay>

Check if a model has internal delays.

== Syntax

- #raw("res = hasInternalDelay(sys)");

== Input argument

/ sys: a LTI model.

== Output argument

/ res: true if the model has internal delays.

== Description

Internal delays appear in #strong[ss]; models, for example when a loop with a delay is closed.


== Example

``````matlab
sys = feedback(ss(-1, 1, 1, 0, 'InputDelay', 1), 1);
hasInternalDelay(sys)
``````


== See also

#nlink(<control_system:1_dynamic_system_models.hasdelay>)[hasdelay];, #nlink(<control_system:2_model_conversion_interconnection.getDelayModel>)[getDelayModel];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
