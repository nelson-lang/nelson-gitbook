# rangesearch

Trouver tous les voisins dans une distance donnée.

## 📝 Syntaxe

- idx = rangesearch(X, Y, r)
- idx = rangesearch(X, Y, r, Name, Value)
- [idx, D] = rangesearch(...)

## 📄 Description


<b>rangesearch</b> trouve toutes les lignes de <b>X</b> dont la distance à chaque ligne de requête de <b>Y</b> n'est pas supérieure à <b>r</b>. 

La recherche est exhaustive et native. Les sorties sont des tableaux de cellules colonnes. Les options prises en charge incluent Distance, NSMethod, SortIndices, P, Scale, Cov, BucketSize et CacheSize.

## 💡 Exemple



```matlab
X = [0 0; 1 0; 0 2; 4 4];
Y = [0 1; 3 4];
[idx, D] = rangesearch(X, Y, 1.1)
```


## 🔗 Voir aussi

[knnsearch](../../statistics/7_clustering_anomaly_detection/knnsearch.md), [pdist](../../statistics/7_clustering_anomaly_detection/pdist.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
