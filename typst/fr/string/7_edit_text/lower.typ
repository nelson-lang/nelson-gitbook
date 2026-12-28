#import "../nelson_help.typ": *

= lower <string:7_edit_text.lower>

Convertir du texte en minuscules.

== Syntaxe

- #raw("res = lower(str)");

== Argument d'entrée

/ str: tableau de caractères, chaîne scalaire, tableau de chaînes ou cellule de vecteurs de caractères.

== Argument de sortie

/ res: texte converti en minuscules avec conservation de la forme d'entrée.

== Description

lower convertit les tableaux de caractères, les chaînes et les tableaux de chaînes en minuscules.

 La forme du texte d'entrée est conservée dans le résultat.


== Exemple

Convertir une chaîne en minuscules.

``````matlab
txt = lower("NelSon")
``````


== Voir aussi

#nlink(<string:7_edit_text.upper>)[upper];, #nlink(<string:7_edit_text.tolower>)[tolower];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
