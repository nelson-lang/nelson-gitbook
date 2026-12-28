#import "../nelson_help.typ": *

= chgFreqUnit <control_system:1_dynamic_system_models.chgFreqUnit>

Changes the frequency unit of a frequency response.

== Syntax

- #raw("g = chgFreqUnit(f, unit)");

== Input argument

/ f: frd model.
/ unit: 'rad\/TimeUnit', 'cycles\/TimeUnit', 'rad\/s', 'Hz', 'kHz', 'MHz', 'GHz', or 'rpm'.

== Output argument

/ g: frd model.

== Description

#strong[chgFreqUnit]; converts the frequencies: the model is the same. Assigning the property #strong[FrequencyUnit]; keeps the numbers instead, and changes the model.


== Example

``````matlab
f = frd([1 2 3], [1 2 3], 'FrequencyUnit', 'Hz');
g = chgFreqUnit(f, 'rad/s');
g.Frequency
``````


== See also

#nlink(<control_system:1_dynamic_system_models.frd>)[frd];, #nlink(<control_system:1_dynamic_system_models.interp>)[interp];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
