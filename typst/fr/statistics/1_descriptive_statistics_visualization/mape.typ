#import "../nelson_help.typ": *

= mape <statistics:1_descriptive_statistics_visualization.mape>

Erreur absolue moyenne en pourcentage.

== Syntaxe

- #raw("E = mape(F, A)");
- #raw("E = mape(F, A, dim)");
- #raw("E = mape(F, A, 'all')");
- #raw("E = mape(..., nanflag)");
- #raw("E = mape(..., 'Weights', w)");

== Argument d'entrée

/ F: valeurs prévues : un tableau single ou double.
/ A: valeurs réelles : un tableau single ou double compatible avec #strong[F];.
/ dim: dimension de calcul, ou #strong['all'];.
/ nanflag: #strong['includenan']; (par défaut) ou #strong['omitnan'];.
/ w: poids donnés avec #strong['Weights']; : un vecteur le long de #strong[dim]; ou un tableau de la taille des données.

== Argument de sortie

/ E: l'erreur absolue moyenne en pourcentage le long de #strong[dim];.

== Description

#strong[E \= mape(F, A)]; renvoie #strong[100 \* mean(abs((A - F) .\/ A))]; le long de la première dimension de taille différente de 1. Une valeur réelle nulle avec une erreur non nulle donné #strong[Inf];.

 Les options de dimension, #strong['all'];, #strong[nanflag]; et #strong['Weights']; fonctionnent comme pour #strong[rmse];.


== Exemple

``````matlab
mape([1 2 4], [1 2 3])
``````


== Voir aussi

#nlink(<statistics:1_descriptive_statistics_visualization.rmse>)[rmse];, #nlink(<statistics:1_descriptive_statistics_visualization.mean>)[mean];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
