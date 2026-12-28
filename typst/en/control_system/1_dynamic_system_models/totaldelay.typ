#import "../nelson_help.typ": *

= totaldelay <control_system:1_dynamic_system_models.totaldelay>

Total delay between each input and each output.

== Syntax

- #raw("td = totaldelay(sys)");

== Input argument

/ sys: a LTI model.

== Output argument

/ td: matrix of delays, with one row for each output and one column for each input.

== Description

#strong[td]; is the sum of the input, output, and channel delays. It is in the time unit of the model in continuous time, and in samples in discrete time.


== Example

``````matlab
sys = tf(1, [1 1], 'InputDelay', 2, 'OutputDelay', 1.5);
td = totaldelay(sys)
``````


== See also

#nlink(<control_system:1_dynamic_system_models.hasdelay>)[hasdelay];, #nlink(<control_system:2_model_conversion_interconnection.absorbDelay>)[absorbDelay];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
