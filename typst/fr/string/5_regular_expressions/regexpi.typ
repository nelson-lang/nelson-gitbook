#import "../nelson_help.typ": *

= regexpi <string:5_regular_expressions.regexpi>

Recherche par expression régulière sans tenir compte de la casse.

== Syntaxe

- #raw("out = regexpi(str, expression)");
- #raw("out = regexpi(str, expression, outkey)");

== Argument d'entrée

/ str: texte à analyser.
/ expression: expression régulière.

== Argument de sortie

/ out: résultat de la recherche.

== Description

#strong[regexpi]; est équivalent à #strong[regexp]; avec la recherche insensible à la casse par défaut.


== Exemple

``````matlab

regexpi('ABC abc', 'abc', 'match')

``````


== Voir aussi

#nlink(<string:5_regular_expressions.regexp>)[regexp];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.17.0], [version initiale],
)

// Auteur: Allan CORNET
