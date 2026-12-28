#import "../nelson_help.typ": *

= ordschur <linear_algebra:3_eigen_singular_values.ordschur>

Réordonne les valeurs propres d'une décomposition de Schur.

== Syntaxe

- #raw("[US, TS] = ordschur(U, T, select)");
- #raw("[US, TS] = ordschur(U, T, region)");
- #raw("[US, TS] = ordschur(U, T, clusters)");

== Argument d'entrée

/ U, T: matrices renvoyées par schur.
/ select: vecteur logique : les valeurs propres choisies viennent en premier.
/ region: 'lhp', 'rhp' (demi-plan gauche ou droit), 'udi' ou 'udo' (intérieur ou extérieur du disque unité).
/ clusters: vecteur d'indices de groupes : les groupes sont triés par ordre décroissant.

== Argument de sortie

/ US, TS: décomposition réordonnée : US\*TS\*US' \= U\*T\*U'.

== Description

#strong[ordschur]; réordonne une décomposition de Schur pour placer les valeurs propres choisies en haut à gauche de TS.


== Exemple

``````matlab
A = [1 2; 3 -4];
[U, T] = schur(A);
[US, TS] = ordschur(U, T, 'rhp');
ordeig(TS)
norm(US * TS * US' - A)
``````


== Voir aussi

#nlink(<linear_algebra:3_eigen_singular_values.schur>)[schur];, #nlink(<linear_algebra:3_eigen_singular_values.ordeig>)[ordeig];, #nlink(<linear_algebra:3_eigen_singular_values.ordqz>)[ordqz];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
