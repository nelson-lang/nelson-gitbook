#import "../nelson_help.typ": *

= clip <elementary_functions:2_elementary_math.clip>

Limiter des valeurs a un intervalle.

== Syntaxe

- #raw("Y = clip(X, lowerBound, upperBound)");

== Argument d'entrée

/ X: un tableau numérique ou logique.
/ lowerBound: un scalaire numérique : borne inférieure de l'intervalle.
/ upperBound: un scalaire numérique : borne supérieure de l'intervalle.

== Argument de sortie

/ Y: le tableau limite, de même taille que X.

== Description

#strong[clip]; limite les valeurs de #strong[X]; a l'intervalle #strong[\[lowerBound, upperBound\]];.

 Les valeurs inférieures à #strong[lowerBound]; sont fixées a #strong[lowerBound]; et les valeurs supérieures à #strong[upperBound]; sont fixées a #strong[upperBound];.

 Les valeurs #strong[NaN]; d'une entrée en virgule flottante sont préservées.


== Exemple

``````matlab
Y = clip([-2 0 5 10], 0, 8)
``````


== Voir aussi

#nlink(<data_analysis:min>)[min];, #nlink(<data_analysis:max>)[max];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.13.0], [initial version],
)

// Auteur: Allan CORNET
