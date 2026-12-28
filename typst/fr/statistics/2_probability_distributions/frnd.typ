#import "../nelson_help.typ": *

= frnd <statistics:2_probability_distributions.frnd>

Nombres aléatoires F

== Syntaxe

- #raw("r = frnd(v1, v2)");
- #raw("r = frnd(v1, v2, sz)");
- #raw("r = frnd(v1, v2, sz1, ..., szN)");

== Argument d'entrée

/ v1: scalaire positif ou tableau : degrés de liberté du numérateur.
/ v2: scalaire positif ou tableau : degrés de liberté du dénominateur.
/ sz: scalaire, vecteur ou dimensions séparées par des virgules : taille de la sortie.

== Argument de sortie

/ r: tableau : valeurs aléatoires.

== Description

#strong[frnd]; génère des valeurs aléatoires de loi F.


== Exemple

``````matlab
rng(0);
r = frnd(5, 7, 2, 3);
``````


== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
