#import "../nelson_help.typ": *

= gamlike <statistics:2_probability_distributions.gamlike>

Log-vraisemblance négative gamma

== Syntaxe

- #raw("nlogL = gamlike(params, x)");
- #raw("[nlogL, avar] = gamlike(params, x, censoring, freq)");

== Argument d'entrée

/ params: vecteur à deux éléments : paramètres de forme et d'échelle.
/ x: tableau réel positif fini non vide : données d'échantillon.
/ censoring: tableau contenant les valeurs 0 ou 1 : indicateurs de censure à droite.
/ freq: tableau de valeurs finies non négatives : fréquences des observations.

== Argument de sortie

/ nlogL: scalaire : log-vraisemblance négative.
/ avar: tableau 2 par 2 : matrice de covariance approchée.

== Description

#strong[gamlike]; évalue la log-vraisemblance négative de la distribution gamma.


== Exemple

``````matlab
x = [0.5 1 2 3 5 8];
phat = gamfit(x);
nlogL = gamlike(phat, x);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.gamfit>)[gamfit];, #nlink(<statistics:2_probability_distributions.gampdf>)[gampdf];, #nlink(<statistics:2_probability_distributions.gamcdf>)[gamcdf];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
