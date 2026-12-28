#import "nelson_help.typ": *

= isequal <dictionary:isequal>

Détermine si des dictionnaires sont égaux.

== Syntaxe

- #raw("tf = isequal(d1, d2)");
- #raw("tf = isequal(d1, d2, ..., dN)");

== Argument d'entrée

/ d1, d2, ..., dN: objets dictionnaire à comparer.

== Argument de sortie

/ tf: scalaire logique : vrai lorsque tous les dictionnaires contiennent les mêmes associations clé-valeur.

== Description

#strong[tf \= isequal(d1, d2)]; retourne vrai lorsque les deux dictionnaires ont la même configuration et les mêmes associations clé-valeur.

 L'égalité des dictionnaires ne dépend pas de l'ordre d'insertion. Si une clé apparaît plusieurs fois pendant la construction, seule la dernière valeur conservée par le dictionnaire est comparée.


== Exemple

``````matlab
d1 = dictionary([1 2], ["one", "two"]);
d2 = dictionary([2 1], ["two", "one"]);
tf = isequal(d1, d2)
``````


== Voir aussi

#nlink(<dictionary:dictionary>)[dictionary];, #nlink(<dictionary:entries>)[entries];, #nlink(<elementary_functions:7_indexing_dimensions.isequal>)[isequal];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [égalité classdef de dictionary],
)

// Auteur: Allan CORNET
