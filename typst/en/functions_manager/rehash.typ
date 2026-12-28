#import "nelson_help.typ": *

= rehash <functions_manager:rehash>

Reinitialize Nelson’s search path directory cache.

== Syntax

- #raw("rehash");
- #raw("rehash path");
- #raw("rehash(option)");

== Input argument

/ option: a character vector or string scalar: 'path', 'toolbox', 'pathreset', 'toolboxreset' or 'toolboxcache'. Every option rescans the path and reloads the changed files.

== Description

#strong[rehash()]; reinitializes Nelson’s search path directory cache.

 Function, script, private and class files changed on disk (write time or size) since they were loaded are reloaded on their next call.

 This happens each time a command is run from the prompt, for the files of the folders added with #strong[addpath];, the current folder and the user path.

 You should use #strong[rehash()]; only when you run a .m file that updates another .m file and calls it before returning to the prompt.


== Example

``````matlab
rehash()
``````


== See also

#nlink(<functions_manager:addpath>)[addpath];, #nlink(<functions_manager:path>)[path];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [changed files are reloaded from the prompt and by rehash; option argument added.],
)

// Author: Allan CORNET
