#import "nelson_help.typ": *

= nelson.ai.mcp.info <ai:nelson.ai.mcp.info>

Return Nelson MCP server information.

== Syntax

- #raw("info = nelson.ai.mcp.info()");

== Description

#strong[nelson.ai.mcp.info]; returns the MCP server version, transport, default display mode, default workspace root, default output limit, exposed tools, resources, prompts, and default policy flags.


== See also

#nlink(<ai:nelson.ai.mcp.server>)[nelson.ai.mcp.server];, #nlink(<ai:mcpusage>)[mcpusage];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)
