#import "nelson_help.typ": *

= nelson.ai.mcp.call <ai:nelson.ai.mcp.call>

Invoke a Nelson assistant tool in the current session.

== Syntax

- #raw("result = nelson.ai.mcp.call(name)");
- #raw("result = nelson.ai.mcp.call(name, args)");

== Input argument

/ name: string scalar or character vector: the tool name, for example 'evaluate\_nelson\_code'.
/ args: scalar struct: the tool arguments, whose fields match the tool input schema.

== Output argument

/ result: scalar struct with fields success, output, error, image, data, and duration.

== Description

#strong[nelson.ai.mcp.call]; runs one of the Nelson assistant tools directly in the live interpreter, without the stdio transport used by #strong[nelson.ai.mcp.server];.

 It is the in-process bridge used by assistant loops such as #strong[nelson.ai.agent];.

 Available tools include evaluate\_nelson\_code, run\_nelson\_file, create\_nelson\_plot, get\_nelson\_workspace, get\_nelson\_help, find\_nelson\_symbol, lint\_nelson\_code, and check\_nelson\_code. See #strong[nelson.ai.mcp.info]; for the full list.


== Example

``````matlab
result = nelson.ai.mcp.call('evaluate_nelson_code', struct('code', 'disp(2 + 3)'));
disp(result.output)

``````


== See also

#nlink(<ai:nelson.ai.agent>)[nelson.ai.agent];, #nlink(<ai:nelson.ai.mcp.info>)[nelson.ai.mcp.info];, #nlink(<ai:nelson.ai.mcp.server>)[nelson.ai.mcp.server];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
