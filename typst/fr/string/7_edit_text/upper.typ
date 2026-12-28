#import "../nelson_help.typ": *

= upper <string:7_edit_text.upper>

Convertir du texte en majuscules.

== Syntaxe

- #raw("res = upper(str)");

== Argument d'entrée

/ str: tableau de caractères, chaîne scalaire, tableau de chaînes ou cellule de vecteurs de caractères.

== Argument de sortie

/ res: texte converti en majuscules avec conservation de la forme d'entrée.

== Description

upper convertit les tableaux de caractères, les chaînes et les tableaux de chaînes en majuscules.

 La forme du texte d'entrée est conservée dans le résultat.


== Exemple

Convertir une chaîne en majuscules.

``````matlab
txt = upper("NelSon")
``````


== Voir aussi

#nlink(<string:7_edit_text.lower>)[lower];, #nlink(<string:7_edit_text.toupper>)[toupper];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
