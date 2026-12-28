#import "nelson_help.typ": *

= what <functions_manager:what>

Get Nelson builtin and macro list.

== Syntax

- #raw("list_builtin = what()");
- #raw("[list_builtin, list_macro] = what()");
- #raw("list_builtin = what(module_name)");
- #raw("[list_builtin, list_macro] = what(module_name)");

== Input argument

/ module\_name: a string: an existing module name. Restricts the result to the builtin and macro functions of that module.

== Output argument

/ list\_builtin: a cell of strings
/ list\_macro: a cell of strings

== Description

#strong[what]; returns the list of all builtin and macro available in current Nelson's session.

 With a #strong[module\_name]; argument, #strong[what]; returns only the builtin and macro functions that belong to that module. An unknown module name raises an error.


== Example

``````matlab
l = what()
[l, m] = what()
[l, m] = what('functions_manager')
``````


== See also

#nlink(<functions_manager:which>)[which];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
