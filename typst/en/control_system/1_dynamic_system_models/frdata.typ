#import "../nelson_help.typ": *

= frdata <control_system:1_dynamic_system_models.frdata>

Data of a frequency response model.

== Syntax

- #raw("[response, frequency, Ts] = frdata(f)");
- #raw("response = frdata(f, 'v')");

== Input argument

/ f: frd model.
/ 'v': returns a column vector for a model with one input and one output.

== Output argument

/ response: response at each frequency, without the delays.
/ frequency: column vector of frequencies.
/ Ts: sample time.

== Description

#strong[frdata]; returns the response, the frequencies, and the sample time of an frd model.


== Example

``````matlab
f = frd([1 2 3], [10 20 30]);
[response, frequency] = frdata(f, 'v')
``````


== See also

#nlink(<control_system:1_dynamic_system_models.frd>)[frd];, #nlink(<control_system:1_dynamic_system_models.tfdata>)[tfdata];, #nlink(<control_system:1_dynamic_system_models.ssdata>)[ssdata];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
