#import "../nelson_help.typ": *

= raylfit <statistics:2_probability_distributions.raylfit>

Estimation de l'échelle Rayleigh

== Syntaxe

- #raw("phat = raylfit(x)");
- #raw("[phat, pci] = raylfit(x, alpha)");
- #raw("[phat, pci] = raylfit(x, alpha, censoring, freq)");

== Argument d'entrée

/ x: vecteur ou matrice réel non négatif fini non vide : données d'échantillon.
/ alpha: scalaire dans l'intervalle \[0, 1\] : niveau de signification. La valeur par défaut est 0.05.
/ censoring: tableau contenant les valeurs 0 ou 1 : indicateurs de censure à droite.
/ freq: tableau de valeurs finies non négatives : fréquences des observations.

== Argument de sortie

/ phat: tableau : estimations du paramètre d'échelle.
/ pci: tableau : intervalles de confiance des estimations.

== Description

#strong[raylfit]; estime le paramètre d'échelle de la distribution Rayleigh.


== Exemple

``````matlab
x = [0.5 1 2 3 5 8];
[phat, pci] = raylfit(x);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.rayllike>)[rayllike];, #nlink(<statistics:2_probability_distributions.raylpdf>)[raylpdf];, #nlink(<statistics:2_probability_distributions.raylcdf>)[raylcdf];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
