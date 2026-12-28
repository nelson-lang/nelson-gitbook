#import "../nelson_help.typ": *

= ordqz <linear_algebra:3_eigen_singular_values.ordqz>

Réordonne les valeurs propres d'une décomposition de Schur généralisée.

== Syntaxe

- #raw("[AAS, BBS, QS, ZS] = ordqz(AA, BB, Q, Z, select)");
- #raw("[AAS, BBS, QS, ZS] = ordqz(AA, BB, Q, Z, region)");
- #raw("[AAS, BBS, QS, ZS] = ordqz(AA, BB, Q, Z, clusters)");

== Argument d'entrée

/ AA, BB, Q, Z: matrices renvoyées par qz.
/ select: vecteur logique : les valeurs propres choisies viennent en premier.
/ region: 'lhp', 'rhp' (demi-plan gauche ou droit), 'udi' ou 'udo' (intérieur ou extérieur du disque unité).
/ clusters: vecteur d'indices de groupes : les groupes sont triés par ordre décroissant.

== Argument de sortie

/ AAS, BBS, QS, ZS: décomposition réordonnée : QS\*A\*ZS \= AAS et QS\*B\*ZS \= BBS.

== Description

#strong[ordqz]; réordonne une décomposition de Schur généralisée pour placer les valeurs propres choisies en haut à gauche.


== Exemple

``````matlab
[AA, BB, Q, Z] = qz([4 1; 0 0.5], eye(2));
[AAS, BBS, QS, ZS] = ordqz(AA, BB, Q, Z, 'udi');
ordeig(AAS, BBS)
``````


== Voir aussi

#nlink(<linear_algebra:3_eigen_singular_values.qz>)[qz];, #nlink(<linear_algebra:3_eigen_singular_values.ordeig>)[ordeig];, #nlink(<linear_algebra:3_eigen_singular_values.ordschur>)[ordschur];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
