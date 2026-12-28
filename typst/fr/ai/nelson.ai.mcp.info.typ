#import "nelson_help.typ": *

= nelson.ai.mcp.info <ai:nelson.ai.mcp.info>

Retourne les informations du serveur MCP Nelson.

== Syntaxe

- #raw("info = nelson.ai.mcp.info()");

== Description

#strong[nelson.ai.mcp.info]; retourne la version, le transport, le mode d'affichage par défaut, la racine de workspace par défaut, la limite de sortie par défaut, les outils, les ressources, les prompts exposés et les politiques par défaut.


== Voir aussi

#nlink(<ai:nelson.ai.mcp.server>)[nelson.ai.mcp.server];, #nlink(<ai:mcpusage>)[mcpusage];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)
