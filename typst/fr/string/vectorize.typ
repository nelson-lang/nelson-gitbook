#import "nelson_help.typ": *

= vectorize <string:vectorize>

Insère des opérateurs élément par élément dans une expression texte.

== Syntaxe

- #raw("s = vectorize(expr)");

== Argument d'entrée

/ expr: Expression sous forme de texte.

== Argument de sortie

/ s: Expression vectorisée sous forme de texte.

== Description

#strong[vectorize]; préfixe les opérateurs puissance, multiplication et division par des points lorsque nécessaire.


== Exemple

``````matlab
s = vectorize('x^2 + y*z')
``````


== Voir aussi

#nlink(<function_handle:str2func>)[str2func];, #nlink(<function_handle:func2str>)[func2str];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
