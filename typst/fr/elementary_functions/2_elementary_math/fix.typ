#import "../nelson_help.typ": *

= fix <elementary_functions:2_elementary_math.fix>

Arrondir vers zéro

== Syntaxe

- #raw("C = fix(A)");

== Argument d'entrée

/ A: une variable

== Argument de sortie

/ C: résultat de fix.

== Description

#strong[fix]; renvoie une matrice d'entiers obtenue en arrondissant chaque élément vers zéro.

 Les entrées sparse single et sparse single complexes sont prises en charge. Seules les entrées non nulles stockées sont arrondies et le résultat conserve le stockage sparse.


== Exemples

``````matlab
fix(pi)
``````

Arrondi vers zéro d'une matrice sparse single.

``````matlab
S = sparse(single([1.2 0; -2.7 3.1]));
C = fix(S)
``````


== Voir aussi

#nlink(<elementary_functions:2_elementary_math.floor>)[floor];, #nlink(<elementary_functions:2_elementary_math.round>)[round];, #nlink(<elementary_functions:2_elementary_math.ceil>)[ceil];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [prise en charge des entrées sparse single et sparse single complexes.],
)

// Auteur: Allan CORNET
