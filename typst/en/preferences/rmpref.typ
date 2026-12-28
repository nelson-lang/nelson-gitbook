#import "nelson_help.typ": *

= rmpref <preferences:rmpref>

Removes a preference group or preferences.

== Syntax

- #raw("rmpref(group)");
- #raw("rmpref(group, pref)");
- #raw("rmpref(group, {pref1, ..., prefN})");

== Input argument

/ group: a character vector or scalar string: the group name. It must be a valid variable name.
/ pref: a character vector or scalar string: one preference name, or a cell array of character vectors or a string array: several preference names. Each name must be a valid variable name.

== Description

#strong[rmpref(group)]; removes the group and all its preferences.

 #strong[rmpref(group, pref)]; removes only the given preferences from the group. The group itself is kept, even when it becomes empty.

 An error is raised when the group does not exist, or when one of the preferences does not exist. In that case nothing is removed. The change is written immediately in the file #strong[preferences.nh5]; of the preferences directory (see #strong[prefdir];).


== Example

Remove some preferences, then the whole group.

``````matlab
setpref('myToolboxDemo', {'a', 'b', 'c'}, {1, 2, 3});
rmpref('myToolboxDemo', {'a', 'b'});
ispref('myToolboxDemo', {'a', 'b', 'c'})
rmpref('myToolboxDemo');
ispref('myToolboxDemo')
``````


== See also

#nlink(<preferences:ispref>)[ispref];, #nlink(<preferences:setpref>)[setpref];, #nlink(<preferences:addpref>)[addpref];, #nlink(<preferences:getpref>)[getpref];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
