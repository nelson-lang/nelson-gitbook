#import "../nelson_help.typ": *

= fdel <control_system:1_dynamic_system_models.fdel>

Retire des fréquences d'une réponse en fréquence.

== Syntaxe

- #raw("g = fdel(f, frequency)");

== Argument d'entrée

/ f: modèle frd.
/ frequency: fréquences à retirer, dans l'unité du modèle.

== Argument de sortie

/ g: modèle frd.

== Description

Pour chaque valeur, #strong[fdel]; retire la fréquence du modèle la plus proche.


== Exemple

``````matlab
f = frd(1:5, 1:5);
g = fdel(f, [2 4]);
g.Frequency
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.frd>)[frd];, #nlink(<control_system:1_dynamic_system_models.fselect>)[fselect];, #nlink(<control_system:1_dynamic_system_models.fcat>)[fcat];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
