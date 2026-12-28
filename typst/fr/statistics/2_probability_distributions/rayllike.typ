#import "../nelson_help.typ": *

= rayllike <statistics:2_probability_distributions.rayllike>

Log-vraisemblance négative Rayleigh

== Syntaxe

- #raw("nlogL = rayllike(b, x)");
- #raw("[nlogL, avar] = rayllike(b, x, censoring, freq)");

== Argument d'entrée

/ b: scalaire positif : paramètre d'échelle.
/ x: tableau réel non négatif fini non vide : données d'échantillon.
/ censoring: tableau contenant les valeurs 0 ou 1 : indicateurs de censure à droite.
/ freq: tableau de valeurs finies non négatives : fréquences des observations.

== Argument de sortie

/ nlogL: scalaire : log-vraisemblance négative.
/ avar: scalaire : variance approchée.

== Description

#strong[rayllike]; évalue la log-vraisemblance négative de la distribution Rayleigh.


== Exemple

``````matlab
x = [0.5 1 2 3 5 8];
b = raylfit(x);
nlogL = rayllike(b, x);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.raylfit>)[raylfit];, #nlink(<statistics:2_probability_distributions.raylpdf>)[raylpdf];, #nlink(<statistics:2_probability_distributions.raylcdf>)[raylcdf];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
