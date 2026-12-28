#import "nelson_help.typ": *

= dlgenerategateway <dynamic_link:dlgenerategateway>

Generates C++ gateway.

== Syntax

- #raw("dlgenerategateway(destinationdir, module_name, builtin_table)");

== Input argument

/ destinationdir: a string: destination directory where is generated the gateway file.
/ module\_name: a string: module name exposed in Nelson.
/ builtin\_table: a cell composed of cell with {name exposed in Nelson, nb output arguments, nb input arguments, builtin type (optional), overload mode (optional)}

== Description

#strong[dlgenerategateway]; generates a C++ gateway used by#strong[addmodule];.

 The builtin type tells how the C++ function is called and what it does with the workspace of its caller:

 

- #strong['CPP\_BUILTIN']; (default): the function receives its inputs only.
- #strong['CPP\_BUILTIN\_WITH\_EVALUATOR'];: the function also receives the evaluator; the variables of the caller are made visible to it before each call.
- #strong['CPP\_BUILTIN\_WITH\_EVALUATOR\_NO\_CALLER\_WORKSPACE'];: the function receives the evaluator but never reads or changes the variables of its caller (no eval, no variable lookup, no nargin or inputname, no user callback), so calls are faster.
- #strong['CPP\_BUILTIN\_WITH\_EVALUATOR\_CALLER\_WORKSPACE\_ACCESS'];: the function receives the evaluator and reads or changes the variables of its caller, as eval, clear or load do; they are made visible before the call and read back after it. The overload mode is #strong['NLS\_OVERLOAD\_AUTO\_ON']; (default) or #strong['NLS\_OVERLOAD\_AUTO\_OFF'];.


== Example

Generate the gateway of a module named my\_module with two builtins

``````matlab
dlgenerategateway(tempdir(), 'my_module', {{'cpp_sum', 1, 2}; {'cpp_sub', 2, 3}});
text = fileread([tempdir(), 'Gateway.cpp'])
``````


== See also

#nlink(<modules_manager:addmodule>)[addmodule];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], ['CPP\_BUILTIN\_WITH\_EVALUATOR\_NO\_CALLER\_WORKSPACE' and 'CPP\_BUILTIN\_WITH\_EVALUATOR\_CALLER\_WORKSPACE\_ACCESS' builtin types.],
)

// Author: Allan CORNET
