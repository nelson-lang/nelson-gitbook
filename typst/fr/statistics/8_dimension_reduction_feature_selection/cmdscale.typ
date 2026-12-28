#import "../nelson_help.typ": *

= cmdscale <statistics:8_dimension_reduction_feature_selection.cmdscale>

Positionnement multidimensionnel classique.

== Syntaxe

- #raw("Y = cmdscale(D)");
- #raw("Y = cmdscale(D, p)");
- #raw("[Y, e] = cmdscale(...)");

== Description

#strong[cmdscale]; calcule une configuration de positionnement multidimensionnel classique à partir d'une matrice de distances, de dissimilarités ou de similarités.

 D peut être une matrice carrée ou un vecteur de distances accepté par squareform. Si p est précisé, seules les coordonnées associées aux valeurs propres positives parmi les p premières dimensions sont retournées.

 Le vecteur e contient les valeurs propres ordonnées de la matrice de produits internes centrée. Lorsque p est précisé, e contient au plus p valeurs.


== Exemple

``````matlab
X = [0 0; 1 0; 0 2; 2 2];
D = squareform(pdist(X));
[Y, e] = cmdscale(D)
``````


== Voir aussi

#nlink(<statistics:7_clustering_anomaly_detection.pdist>)[pdist];, #nlink(<statistics:7_clustering_anomaly_detection.squareform>)[squareform];, #nlink(<statistics:8_dimension_reduction_feature_selection.pca>)[pca];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
