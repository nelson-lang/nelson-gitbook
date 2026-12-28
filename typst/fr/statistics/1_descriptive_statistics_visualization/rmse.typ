#import "../nelson_help.typ": *

= rmse <statistics:1_descriptive_statistics_visualization.rmse>

Erreur quadratique moyenne.

== Syntaxe

- #raw("E = rmse(F, A)");
- #raw("E = rmse(F, A, dim)");
- #raw("E = rmse(F, A, 'all')");
- #raw("E = rmse(..., nanflag)");
- #raw("E = rmse(..., 'Weights', w)");

== Argument d'entrée

/ F: valeurs prévues : un tableau single ou double.
/ A: valeurs réelles : un tableau single ou double compatible avec #strong[F];.
/ dim: dimension de calcul, ou #strong['all'];.
/ nanflag: #strong['includenan']; (par défaut) ou #strong['omitnan'];.
/ w: poids donnés avec #strong['Weights']; : un vecteur le long de #strong[dim]; ou un tableau de la taille des données.

== Argument de sortie

/ E: l'erreur quadratique moyenne le long de #strong[dim];, en single si une entrée est single.

== Description

#strong[E \= rmse(F, A)]; renvoie #strong[sqrt(mean(abs(F - A).^2))]; le long de la première dimension de taille différente de 1. #strong[F]; et #strong[A]; suivent l'expansion implicite.

 Avec #strong['Weights', w];, la moyenne est pondérée : #strong[sqrt(sum(w .\* abs(F - A).^2) \/ sum(w))];. #strong['omitnan']; ignore les erreurs #strong[NaN]; et leurs poids.


== Exemple

``````matlab
rmse([1 2 3], [1 2 4])
rmse([1 2; 3 4], [2 2; 3 6], 2)
``````


== Voir aussi

#nlink(<statistics:1_descriptive_statistics_visualization.mape>)[mape];, #nlink(<statistics:1_descriptive_statistics_visualization.mean>)[mean];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
