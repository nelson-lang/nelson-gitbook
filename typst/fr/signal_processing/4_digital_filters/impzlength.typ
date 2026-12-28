#import "../nelson_help.typ": *

= impzlength <signal_processing:4_digital_filters.impzlength>

Longueur estimée d'une réponse impulsionnelle.

== Syntaxe

- #raw("N = impzlength(B, A)");
- #raw("N = impzlength(B, A, tolerance)");

== Argument d'entrée

/ B: coefficients du numérateur.
/ A: coefficients du dénominateur.
/ tolerance: tolérance de troncature de la réponse.

== Argument de sortie

/ N: longueur estimée.

== Description

#strong[impzlength]; retourne une longueur pratique pour les calculs de réponse impulsionnelle.


== Exemple

``````matlab

n = impzlength([1 1], 1);

``````


== Voir aussi

#nlink(<signal_processing:4_digital_filters.impz>)[impz];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
