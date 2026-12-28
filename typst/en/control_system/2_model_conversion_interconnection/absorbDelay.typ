#import "../nelson_help.typ": *

= absorbDelay <control_system:2_model_conversion_interconnection.absorbDelay>

Replace time delays.

== Syntax

- #raw("sysnd = absorbDelay(sysd)");
- #raw("[sysnd, G] = absorbDelay(sysd)");

== Input argument

/ sysd: model with delays.

== Output argument

/ sysnd: equivalent model.
/ G: matrix that gives the initial states of #strong[sysnd]; from those of #strong[sysd];, for a #strong[ss]; model.

== Description

In discrete time, the delays become poles at #strong[z \= 0];. In continuous time, the delays of a #strong[ss]; model become internal delays.


== Example

``````matlab
sys = tf(1, [1 0.5], 0.1, 'InputDelay', 2);
absorbDelay(sys)
``````


== See also

#nlink(<control_system:1_dynamic_system_models.hasdelay>)[hasdelay];, #nlink(<control_system:1_dynamic_system_models.totaldelay>)[totaldelay];, #nlink(<control_system:2_model_conversion_interconnection.pade>)[pade];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
