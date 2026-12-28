#import "nelson_help.typ": *

= dbstack <debugger:dbstack>

call stack.

== Syntax

- #raw("dbstack");
- #raw("st = dbstack()");
- #raw("dbstack(omit)");
- #raw("[st, I] = dbstack(omit)");
- #raw("dbstack('-completenames')");
- #raw("st = dbstack('-completenames')");
- #raw("dbstack('-completenames', omit)");
- #raw("st = dbstack('-completenames', omit)");

== Input argument

/ omit: an integer value: number of innermost frames left out (0 by default).

== Output argument

/ st: a struct
/ I: an integer: index in st of the frame of the current workspace (1 unless dbup moved it).

== Description

#strong[dbstack]; displays the file names and line numbers of the function calls.

 #strong[dbstack('-completenames')]; displays the full file names.

 A local function is displayed as #strong[file\>local\_function];, the form #strong[dbstop]; and #strong[which]; take; the #strong[name]; field of the output holds the function name alone.

 The frame of the current workspace is marked with #strong[\>];. Built-in functions have no frame.


== Example

Creates a myfun.m and calls it.

``````matlab
function myfun(x)
dbstack();
end
``````


== See also

#nlink(<functions_manager:which>)[which];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [Local functions displayed as file\>local\_function, one line per call: In name (line n); omit counts the frames shown; current frame marked; output I.],
)

// Author: Allan CORNET
