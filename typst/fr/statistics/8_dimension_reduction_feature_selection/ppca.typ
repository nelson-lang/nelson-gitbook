#import "../nelson_help.typ": *

= ppca <statistics:8_dimension_reduction_feature_selection.ppca>

Analyse en composantes principales probabiliste.

== Syntaxe

- #raw("[coeff, score, pcvar] = ppca(Y, K)");
- #raw("[coeff, score, pcvar, mu, v, S] = ppca(Y, K, Name, Value)");

== Description

#strong[ppca]; calcule un modèle probabiliste de composantes principales pour une matrice réelle. Les valeurs manquantes codées par NaN sont estimées itérativement.

 Les options nom-valeur supportées sont W0, v0 et Options. La structure Options peut être créée avec statset et supporte Display, MaxIter, TolFun et TolX.

 La structure S contient les champs W, Xexp, Recon, v, NumIter, RMSResid et nloglk.


== Exemple

``````matlab
Y = [1 2 3; 2 NaN 5; 4 5 8; 5 7 NaN; 7 8 13];
[coeff, score, pcvar, mu, v, S] = ppca(Y, 2)
``````


== Voir aussi

#nlink(<statistics:8_dimension_reduction_feature_selection.pca>)[pca];, #nlink(<statistics:8_dimension_reduction_feature_selection.pcacov>)[pcacov];, #nlink(<statistics:9_design_of_experiments.statset>)[statset];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
