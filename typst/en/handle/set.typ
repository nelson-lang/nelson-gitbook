#import "nelson_help.typ": *

= set <handle:set>

Set a property value of an handle object.

== Syntax

- #raw("R = set(h, property_name, value)");
- #raw("set(h, s)");
- #raw("set(h, names, values)");

== Input argument

/ h: an handle object.
/ property\_name: a string: property name.
/ value: a variable.
/ s: a struct: field names are property names, field values are property values.
/ names: a cell array of N property names (character vectors or string scalars).
/ values: a 1-by-N cell array of values for every object, or an M-by-N cell array with row k for the k-th of M graphics objects.

== Output argument

/ R: user-settable properties and possible values for the object identified by h.

== Description

This routine can be used to modify the value of a specified property from an handle object.

 For graphics objects, set(h, s) sets each field of the struct s as a property. With a struct array, each element is applied in turn.

 set(h, names, values) sets the properties listed in the cell array names to the matching values.

 Properties are applied in the given order: Position given before Units is converted to the new units.

 Struct, cell and name\/value forms can be combined in one call.


== See also

#nlink(<qml_engine:QObject_set>)[QObject\_set (set)];, #nlink(<handle:get>)[get];, #nlink(<handle:invoke>)[invoke];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [set(h, s) and set(h, names, values) for graphics objects.],
)

// Author: Allan CORNET
