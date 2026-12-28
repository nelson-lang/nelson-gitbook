#import "../nelson_help.typ": *

= gamfit <statistics:2_probability_distributions.gamfit>

Estimations des paramètres gamma

== Syntaxe

- #raw("phat = gamfit(x)");
- #raw("[phat, pci] = gamfit(x, alpha)");
- #raw("[phat, pci] = gamfit(x, alpha, censoring, freq)");
- #raw("[phat, pci] = gamfit(x, alpha, censoring, freq, options)");

== Argument d'entrée

/ x: vecteur ou matrice réel positif fini non vide : données d'échantillon.
/ alpha: scalaire dans l'intervalle \[0, 1\] : niveau de signification. La valeur par défaut est 0.05.
/ censoring: tableau contenant les valeurs 0 ou 1 : indicateurs de censure à droite.
/ freq: tableau de valeurs finies non négatives : fréquences des observations.
/ options: structure scalaire : options d'ajustement. MaxIter et TolX sont utilisés s'ils sont fournis.

== Argument de sortie

/ phat: tableau : estimations des paramètres de forme et d'échelle.
/ pci: tableau : intervalles de confiance des estimations.

== Description

#strong[gamfit]; estime les paramètres de la distribution gamma.


== Exemple

``````matlab
x = [0.5 1 2 3 5 8];
[phat, pci] = gamfit(x);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.gamlike>)[gamlike];, #nlink(<statistics:2_probability_distributions.gampdf>)[gampdf];, #nlink(<statistics:2_probability_distributions.gamcdf>)[gamcdf];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
