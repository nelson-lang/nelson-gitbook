#import "nelson_help.typ": *

= getpref <preferences:getpref>

Gets the value of persistent preferences.

== Syntax

- #raw("s = getpref()");
- #raw("g = getpref(group)");
- #raw("value = getpref(group, pref)");
- #raw("value = getpref(group, pref, default)");
- #raw("values = getpref(group, {pref1, ..., prefN})");
- #raw("values = getpref(group, {pref1, ..., prefN}, {default1, ..., defaultN})");

== Input argument

/ group: a character vector or scalar string: the group name. It must be a valid variable name.
/ pref: a character vector or scalar string: one preference name, or a cell array of character vectors or a string array: several preference names. Each name must be a valid variable name.
/ default: any value used when the preference does not exist. With several names, a cell array with one default value for each name.

== Output argument

/ s: a struct with one field for each group. Each field is a struct with one field for each preference of that group.
/ g: a struct with one field for each preference of #strong[group];, or an empty double \[\] when the group does not exist.
/ value: the value of the preference.
/ values: a cell array with the same size as pref, holding the value of each preference.

== Description

#strong[s \= getpref()]; returns all the stored preferences, organized by group. It returns a struct without fields when no preference is stored.

 #strong[g \= getpref(group)]; returns all the preferences of #strong[group]; in a struct, one field for each preference. It returns an empty double \[\] (no error) when the group does not exist.

 #strong[value \= getpref(group, pref)]; returns the value of the preference #strong[pref]; in #strong[group];. An error is raised when the group or the preference does not exist. When #strong[pref]; holds several names, the values are returned in a cell array with the same size as #strong[pref];.

 #strong[value \= getpref(group, pref, default)]; returns the stored value when the preference exists. Otherwise the preference is created with #strong[default]; as value (the group is created too if needed) and #strong[default]; is returned. With several names, #strong[default]; must be a cell array with one value for each name, and only the missing preferences are created.

 Preferences are read from the file #strong[preferences.nh5]; of the preferences directory (see #strong[prefdir];).


== Example

Read preferences, with and without default values, then remove the group.

``````matlab
setpref('myToolboxDemo', 'theme', 'dark');
theme = getpref('myToolboxDemo', 'theme')
fontSize = getpref('myToolboxDemo', 'fontSize', 12)
ispref('myToolboxDemo', 'fontSize')
values = getpref('myToolboxDemo', {'theme', 'fontSize', 'margin'}, {'light', 10, 5})
g = getpref('myToolboxDemo')
s = getpref();
s.myToolboxDemo
rmpref('myToolboxDemo');
``````


== See also

#nlink(<preferences:setpref>)[setpref];, #nlink(<preferences:addpref>)[addpref];, #nlink(<preferences:ispref>)[ispref];, #nlink(<preferences:rmpref>)[rmpref];, #nlink(<core:prefdir>)[prefdir];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
