#import "nelson_help.typ": *

= ispref <preferences:ispref>

Checks whether a preference group or preferences exist.

== Syntax

- #raw("tf = ispref(group)");
- #raw("tf = ispref(group, pref)");
- #raw("tf = ispref(group, {pref1, ..., prefN})");

== Input argument

/ group: a character vector or scalar string: the group name. It must be a valid variable name.
/ pref: a character vector or scalar string: one preference name, or a cell array of character vectors or a string array: several preference names. Each name must be a valid variable name.

== Output argument

/ tf: a logical scalar, or a logical array with the same size as pref when several names are given.

== Description

#strong[tf \= ispref(group)]; returns #strong[true]; when the preference group exists, and #strong[false]; otherwise.

 #strong[tf \= ispref(group, pref)]; returns #strong[true]; when the preference exists in the group. With several names, the result is a logical array with one element for each name. A missing group gives #strong[false]; for every name and does not raise an error.

 An error is raised when a group or preference name is not a valid variable name.


== Example

Check for a group and for several preferences, then remove the group.

``````matlab
ispref('myToolboxDemo')
setpref('myToolboxDemo', 'precision', 4);
ispref('myToolboxDemo')
ispref('myToolboxDemo', {'precision', 'units'})
rmpref('myToolboxDemo');
``````


== See also

#nlink(<preferences:getpref>)[getpref];, #nlink(<preferences:setpref>)[setpref];, #nlink(<preferences:addpref>)[addpref];, #nlink(<preferences:rmpref>)[rmpref];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
