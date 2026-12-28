#import "../nelson_help.typ": *

= fselect <control_system:1_dynamic_system_models.fselect>

Keeps some frequencies of a frequency response.

== Syntax

- #raw("g = fselect(f, index)");
- #raw("g = fselect(f, fmin, fmax)");

== Input argument

/ f: frd model.
/ index: positions of the kept frequencies.
/ fmin, fmax: bounds of the kept interval, in the unit of the model.

== Output argument

/ g: frd model.

== Description

#strong[fselect]; keeps the frequencies with the given positions, or those of an interval, bounds included.


== Example

``````matlab
f = frd(1:5, 1:5);
g = fselect(f, 2, 4);
g.Frequency
h = fselect(f, [1 5]);
h.Frequency
``````


== See also

#nlink(<control_system:1_dynamic_system_models.frd>)[frd];, #nlink(<control_system:1_dynamic_system_models.fdel>)[fdel];, #nlink(<control_system:1_dynamic_system_models.fcat>)[fcat];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
