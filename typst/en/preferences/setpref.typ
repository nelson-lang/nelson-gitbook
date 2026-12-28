#import "nelson_help.typ": *

= setpref <preferences:setpref>

Sets the value of persistent preferences.

== Syntax

- #raw("setpref(group, pref, value)");
- #raw("setpref(group, {pref1, ..., prefN}, {value1, ..., valueN})");

== Input argument

/ group: a character vector or scalar string: the group name. It must be a valid variable name.
/ pref: a character vector or scalar string: one preference name, or a cell array of character vectors or a string array: several preference names. Each name must be a valid variable name.
/ value: any value when pref is a single name, or a cell array with one value for each name when pref holds several names.

== Description

#strong[setpref(group, pref, value)]; stores #strong[value]; in the preference #strong[pref]; of #strong[group];. The group and the preference are created when they do not exist, and an existing value is replaced.

 The value can be of any type that Nelson can save (numeric, logical, text, cell, struct, ...). It is written immediately in the file #strong[preferences.nh5]; of the preferences directory (see #strong[prefdir];), so it is kept for the next Nelson session.

 When several names are given, #strong[value]; must be a cell array with the same number of elements, otherwise an error is raised.


== Example

Store, replace and read preferences, then remove the group.

``````matlab
setpref('myToolboxDemo', 'lastFolder', tempdir());
setpref('myToolboxDemo', 'lastFolder', pwd());
setpref('myToolboxDemo', ["width", "height"], {640, 480});
getpref('myToolboxDemo', 'lastFolder')
getpref('myToolboxDemo', {'width', 'height'})
rmpref('myToolboxDemo');
``````


== See also

#nlink(<preferences:addpref>)[addpref];, #nlink(<preferences:getpref>)[getpref];, #nlink(<preferences:ispref>)[ispref];, #nlink(<preferences:rmpref>)[rmpref];, #nlink(<core:prefdir>)[prefdir];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
