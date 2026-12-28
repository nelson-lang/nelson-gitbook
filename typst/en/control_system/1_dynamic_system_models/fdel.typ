#import "../nelson_help.typ": *

= fdel <control_system:1_dynamic_system_models.fdel>

Removes frequencies from a frequency response.

== Syntax

- #raw("g = fdel(f, frequency)");

== Input argument

/ f: frd model.
/ frequency: frequencies to remove, in the unit of the model.

== Output argument

/ g: frd model.

== Description

For each value, #strong[fdel]; removes the closest frequency of the model.


== Example

``````matlab
f = frd(1:5, 1:5);
g = fdel(f, [2 4]);
g.Frequency
``````


== See also

#nlink(<control_system:1_dynamic_system_models.frd>)[frd];, #nlink(<control_system:1_dynamic_system_models.fselect>)[fselect];, #nlink(<control_system:1_dynamic_system_models.fcat>)[fcat];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
