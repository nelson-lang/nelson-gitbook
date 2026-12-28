#import "../nelson_help.typ": *

= binofit <statistics:2_probability_distributions.binofit>

Estimation de probabilité binomiale

== Syntaxe

- #raw("pHat = binofit(x, n)");
- #raw("[pHat, pCI] = binofit(x, n, alpha)");

== Argument d'entrée

/ x: tableau réel non vide d'entiers finis positifs ou nuls : succès observes.
/ n: tableau ou scalaire réel non vide d'entiers finis positifs ou nuls : nombres d'essais. Chaque valeur doit être supérieure ou égale à la valeur correspondante dans x.
/ alpha: scalaire dans l'intervalle \[0, 1\] : niveau de signification. La valeur par défaut est 0.05.

== Argument de sortie

/ pHat: tableau : probabilités binomiales estimées.
/ pCI: tableau : intervalles de confiance des estimations. La première colonne contient les bornes inférieures et la seconde les bornes supérieures.

== Description

#strong[binofit]; estime les probabilités binomiales à partir des succès observes et des nombres d'essais.


== Exemple

``````matlab
x = [0 2 5 8 10];
n = 10;
[pHat, pCI] = binofit(x, n);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.binolike>)[binolike];, #nlink(<statistics:2_probability_distributions.binopdf>)[binopdf];, #nlink(<statistics:2_probability_distributions.binocdf>)[binocdf];, #nlink(<statistics:2_probability_distributions.binornd>)[binornd];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
