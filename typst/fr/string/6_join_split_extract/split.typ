#import "../nelson_help.typ": *

= split <string:6_join_split_extract.split>

Découpe le texte aux délimiteurs.

== Syntaxe

- #raw("R = split(...)");

== Description

#strong[split]; Découpe le texte aux délimiteurs.


== Exemple

``````matlab
split("a,b,c", ",")
``````


== Voir aussi

#nlink(<string:6_join_split_extract.splitlines>)[splitlines];, #nlink(<string:6_join_split_extract.strsplit>)[strsplit];, #nlink(<string:6_join_split_extract.join>)[join];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
