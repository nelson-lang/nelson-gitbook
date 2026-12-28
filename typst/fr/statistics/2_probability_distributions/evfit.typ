#import "../nelson_help.typ": *

= evfit <statistics:2_probability_distributions.evfit>

Estimation des paramètres de la loi extrême value

== Syntaxe

- #raw("phat = evfit(x)");
- #raw("[phat, pci] = evfit(x, alpha)");
- #raw("[phat, pci] = evfit(x, alpha, censoring, freq)");
- #raw("[phat, pci] = evfit(x, alpha, censoring, freq, options)");

== Argument d'entrée

/ x: vecteur ou matrice réel non vide : données d'échantillon.
/ alpha: scalaire dans l'intervalle \[0, 1\] : niveau de signification. La valeur par défaut est 0.05.
/ censoring: tableau contenant des valeurs 0 ou 1 : indicateurs de censure à droite.
/ freq: tableau de valeurs finies non négatives : fréquences d'observation.
/ options: structure scalaire : options acceptées pour compatibilité.

== Argument de sortie

/ phat: tableau : estimations des paramètres de position et d'échelle.
/ pci: tableau : intervalles de confiance des estimations.

== Description

#strong[evfit]; estime les paramètres de la loi extrême value.


== Exemple

``````matlab
x = [-2 -1 0 1 2 3];
[phat, pci] = evfit(x);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.evlike>)[evlike];, #nlink(<statistics:2_probability_distributions.evpdf>)[evpdf];, #nlink(<statistics:2_probability_distributions.evcdf>)[evcdf];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
