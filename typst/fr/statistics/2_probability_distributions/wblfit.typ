#import "../nelson_help.typ": *

= wblfit <statistics:2_probability_distributions.wblfit>

Estimation des paramètres de la loi Weibull

== Syntaxe

- #raw("phat = wblfit(x)");
- #raw("[phat, pci] = wblfit(x, alpha)");
- #raw("[phat, pci] = wblfit(x, alpha, censoring, freq)");
- #raw("[phat, pci] = wblfit(x, alpha, censoring, freq, options)");

== Argument d'entrée

/ x: vecteur ou matrice réel positif fini non vide : données d'échantillon.
/ alpha: scalaire dans l'intervalle \[0, 1\] : niveau de signification. La valeur par défaut est 0.05.
/ censoring: tableau contenant des valeurs 0 ou 1 : indicateurs de censure à droite.
/ freq: tableau de valeurs finies non négatives : fréquences d'observation.
/ options: structure scalaire : options d'ajustement. MaxIter et TolX sont utilisés si fournis.

== Argument de sortie

/ phat: tableau : estimations des paramètres d'échelle et de forme.
/ pci: tableau : intervalles de confiance des estimations.

== Description

#strong[wblfit]; estime les paramètres de la loi Weibull.


== Exemple

``````matlab
x = [0.5 1 2 3 5 8];
[phat, pci] = wblfit(x);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.wbllike>)[wbllike];, #nlink(<statistics:2_probability_distributions.wblpdf>)[wblpdf];, #nlink(<statistics:2_probability_distributions.wblcdf>)[wblcdf];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
