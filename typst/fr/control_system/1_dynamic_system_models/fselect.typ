#import "../nelson_help.typ": *

= fselect <control_system:1_dynamic_system_models.fselect>

Garde certaines fréquences d'une réponse en fréquence.

== Syntaxe

- #raw("g = fselect(f, index)");
- #raw("g = fselect(f, fmin, fmax)");

== Argument d'entrée

/ f: modèle frd.
/ index: positions des fréquences gardées.
/ fmin, fmax: bornes de l'intervalle gardé, dans l'unité du modèle.

== Argument de sortie

/ g: modèle frd.

== Description

#strong[fselect]; garde les fréquences aux positions données, ou celles d'un intervalle, bornes comprises.


== Exemple

``````matlab
f = frd(1:5, 1:5);
g = fselect(f, 2, 4);
g.Frequency
h = fselect(f, [1 5]);
h.Frequency
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.frd>)[frd];, #nlink(<control_system:1_dynamic_system_models.fdel>)[fdel];, #nlink(<control_system:1_dynamic_system_models.fcat>)[fcat];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
