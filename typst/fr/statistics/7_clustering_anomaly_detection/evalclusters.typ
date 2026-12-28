#import "../nelson_help.typ": *

= evalclusters <statistics:7_clustering_anomaly_detection.evalclusters>

Évaluer des solutions de clustering.

== Syntaxe

- #raw("eva = evalclusters(X, clust, criterion)");
- #raw("eva = evalclusters(X, clust, criterion, Name, Value)");

== Description

#strong[evalclusters]; évalue des solutions de clustering pour les lignes de #strong[X];.

 Les critères pris en charge sont silhouette, CalinskiHarabasz et DaviesBouldin. L'entrée de clustering peut être une matrice d'étiquettes, kmeans, linkage ou un handle de fonction. Le résultat est une structure avec les propriétés d'évaluation.


== Exemples

``````matlab
X = [0; 1; 10; 11];
C = [1 1; 1 1; 1 2; 1 2];
eva = evalclusters(X, C, 'CalinskiHarabasz')
``````

``````matlab
X = [0; 1; 10; 11];
eva = evalclusters(X, 'kmeans', 'silhouette', 'KList', 1:3)
``````


== Voir aussi

#nlink(<statistics:7_clustering_anomaly_detection.clusterdata>)[clusterdata];, #nlink(<statistics:7_clustering_anomaly_detection.kmeans>)[kmeans];, #nlink(<statistics:7_clustering_anomaly_detection.silhouette>)[silhouette];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
