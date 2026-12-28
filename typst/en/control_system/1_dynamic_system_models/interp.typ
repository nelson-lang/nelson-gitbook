#import "../nelson_help.typ": *

= interp <control_system:1_dynamic_system_models.interp>

Estimates a frequency response at other frequencies.

== Syntax

- #raw("g = interp(f, frequency)");

== Input argument

/ f: frd model.
/ frequency: vector of frequencies, in the unit of the model.

== Output argument

/ g: frd model.

== Description

Between two known frequencies, the logarithm of the magnitude and the phase vary linearly with the logarithm of the frequency.

 The response is NaN outside of the range of known frequencies.


== Example

``````matlab
f = frd([1 4 9], [1 2 3]);
g = interp(f, [1.5 2.5]);
g.ResponseData
``````


== See also

#nlink(<control_system:1_dynamic_system_models.frd>)[frd];, #nlink(<control_system:3_linear_analysis.freqresp>)[freqresp];, #nlink(<control_system:1_dynamic_system_models.fselect>)[fselect];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
