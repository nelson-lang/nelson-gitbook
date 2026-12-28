#import "nelson_help.typ": *

= nelson.ai.isAssistantEnabled <ai:nelson.ai.isAssistantEnabled>

True when the AI assistant UI is enabled.

== Syntax

- #raw("tf = nelson.ai.isAssistantEnabled()");

== Description

#strong[nelson.ai.isAssistantEnabled]; returns #strong[true]; when the AI assistant user interface is enabled for the running session, and #strong[false]; otherwise.

 The assistant panels (the console dock, the editor and notebook helpers, and the NFlow build pane) are hidden by default. They appear only when the environment variable #strong[NELSON\_ASSISTANT\_AI]; is set to #strong[1]; before Nelson starts.

 The #strong[nelson.ai.\*]; functions stay callable from the console and scripts whether or not the user interface is enabled. The Qt, web and NFlow front-ends read the same environment variable, so this function is the scriptable mirror of that gate.


== Example

Check whether the assistant user interface is enabled.

``````matlab

tf = nelson.ai.isAssistantEnabled()

``````


== See also

#nlink(<ai:nelson.ai.ask>)[nelson.ai.ask];, #nlink(<ai:nelson.ai.agent>)[nelson.ai.agent];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)
