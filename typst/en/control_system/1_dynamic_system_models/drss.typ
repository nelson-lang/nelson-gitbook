#import "../nelson_help.typ": *

= drss <control_system:1_dynamic_system_models.drss>

Random stable discrete-time state-space model.

== Syntax

- #raw("sys = drss(n)");
- #raw("sys = drss(n, p, m)");
- #raw("sys = drss(n, p, m, s1, s2, ...)");

== Input argument

/ n: number of states, random by default.
/ p: number of outputs, 1 by default.
/ m: number of inputs, 1 by default.
/ s1, s2: sizes of an array of models.

== Output argument

/ sys: ss model, or array of ss models.

== Description

#strong[drss]; creates a stable model with random values. Some elements of #strong[B];, #strong[C];, and #strong[D]; are zero. The sample time is not specified (-1).

 Use #strong[rng]; to get the same model again.


== Example

``````matlab
sys = drss(3, 2, 1)
isstable(sys)
``````


== See also

#nlink(<control_system:1_dynamic_system_models.rss>)[rss];, #nlink(<control_system:1_dynamic_system_models.ss>)[ss];, #nlink(<signal_processing:4_digital_filters.isstable>)[isstable];, #nlink(<control_system:1_dynamic_system_models.stack>)[stack];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
