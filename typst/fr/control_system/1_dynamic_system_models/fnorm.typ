#import "../nelson_help.typ": *

= fnorm <control_system:1_dynamic_system_models.fnorm>

Norme d'une réponse en fréquence à chaque fréquence.

== Syntaxe

- #raw("g = fnorm(f)");

== Argument d'entrée

/ f: modèle frd.

== Argument de sortie

/ g: modèle frd à une entrée et une sortie.

== Description

#strong[fnorm]; renvoie la plus grande valeur singulière de la réponse à chaque fréquence.


== Exemple

``````matlab
f = frd(cat(3, [3 0; 0 4], [1 0; 0 2]), [1 2]);
g = fnorm(f)
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.frd>)[frd];, #nlink(<control_system:3_linear_analysis.sigma>)[sigma];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
