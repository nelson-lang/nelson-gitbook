#import "../nelson_help.typ": *

= nbinfit <statistics:2_probability_distributions.nbinfit>

Estimation des paramètres binomiaux négatifs

== Syntaxe

- #raw("phat = nbinfit(x)");
- #raw("[phat, pci] = nbinfit(x, alpha, censoring, freq, options)");

== Argument d'entrée

/ x: vecteur ou matrice réel non vide d'entiers finis positifs ou nuls : échecs observes.
/ alpha: scalaire dans l'intervalle \[0, 1\] : niveau de signification. La valeur par défaut est 0.05.
/ censoring: tableau contenant les valeurs 0 ou 1. La valeur par défaut est un tableau de zéros.
/ freq: tableau fini positif ou nul de fréquences d'observation. La valeur par défaut est un tableau de uns.
/ options: structure créée par statset. MaxIter et TolX sont utilisés.

== Argument de sortie

/ phat: tableau : estimations de r et p.
/ pci: tableau : intervalles de confiance de r et p.

== Description

#strong[nbinfit]; estime les paramètres de la loi binomiale négative.


== Exemple

``````matlab
x = [0 1 2 4 6 9 12 15];
[phat, pci] = nbinfit(x);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.nbinlike>)[nbinlike];, #nlink(<statistics:2_probability_distributions.nbinpdf>)[nbinpdf];, #nlink(<statistics:2_probability_distributions.nbincdf>)[nbincdf];, #nlink(<statistics:2_probability_distributions.nbinrnd>)[nbinrnd];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
