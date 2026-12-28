#import "../nelson_help.typ": *

= allmargin <control_system:3_linear_analysis.allmargin>

Gain, phase, and delay margins.

== Syntax

- #raw("S = allmargin(L)");
- #raw("S = allmargin(mag, phase, w)");
- #raw("S = allmargin(mag, phase, w, Ts)");

== Input argument

/ L: open-loop model.
/ mag, phase, w: gain (absolute value), phase in degrees, and frequencies of the open-loop response.
/ Ts: sample time.

== Output argument

/ S: structure with all the margins.

== Description

#strong[S]; has the fields #strong[GainMargin];, #strong[GMFrequency];, #strong[PhaseMargin];, #strong[PMFrequency];, #strong[DelayMargin];, #strong[DMFrequency];, and #strong[Stable];. #strong[Stable]; is 1 when the loop closed with a unit negative feedback is stable, 0 when it is not, and #strong[NaN]; when it is not known.

 Gain margins are absolute values, phase margins are in degrees, and delay margins are in the time unit of the model, or in samples in discrete time.


== Example

``````matlab
S = allmargin(tf(4, [1 3 3 1]))
``````


== See also

#nlink(<control_system:3_linear_analysis.margin>)[margin];, #nlink(<control_system:3_linear_analysis.bode>)[bode];, #nlink(<signal_processing:4_digital_filters.isstable>)[isstable];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
