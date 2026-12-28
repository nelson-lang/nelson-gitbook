#import "nelson_help.typ": *

= nelson.ai.acp.permissionMode <ai:nelson.ai.acp.permissionMode>

Get or set the assistant file-access permission mode.

== Syntax

- #raw("mode = nelson.ai.acp.permissionMode()");
- #raw("mode = nelson.ai.acp.permissionMode(newMode)");

== Input argument

/ newMode: a string: #strong[always\_ask];, #strong[auto]; or #strong[full];. An unrecognized value is ignored.

== Output argument

/ mode: a string: the effective permission mode after the call.

== Description

#strong[nelson.ai.acp.permissionMode]; reads or changes how the assistant's file-access requests are approved. Called with no argument it returns the current mode; called with a mode it sets it and returns the effective value.

 The modes are:

 #strong[always\_ask];: prompt on every request. This is the default and the safest.

 #strong[auto];: auto-allow safe requests (read, list, search) and prompt only for risky ones (write, edit, execute, network).

 #strong[full];: never prompt, allow everything.

 The mode is session-wide and is remembered across restarts in the preferences directory, so it is set once rather than every session. The assistant pane permission selector reads and writes this value.


== Examples

Read the current permission mode.

``````matlab

mode = nelson.ai.acp.permissionMode()

``````

Auto-allow safe requests and prompt only for risky ones.

``````matlab

nelson.ai.acp.permissionMode('auto')

``````


== See also

#nlink(<ai:nelson.ai.agent>)[nelson.ai.agent];, #nlink(<ai:nelson.ai.skills>)[nelson.ai.skills];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)
