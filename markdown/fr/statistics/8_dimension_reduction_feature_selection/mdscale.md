# mdscale

Positionnement multidimensionnel non classique.

## 📝 Syntaxe

- Y = mdscale(D, p)
- Y = mdscale(D, p, Name, Value)
- [Y, stress] = mdscale(...)
- [Y, stress, disparities] = mdscale(...)

## 📄 Description


<b>mdscale</b> calcule une configuration de positionnement multidimensionnel à partir d'une matrice de dissimilarités ou d'un vecteur de distances. 

Les options nom-valeur incluent Criterion, Weights, Start, Replicates et Options. Les critères supportés sont stress, sstress, metricstress, metricsstress, sammon et strain. 

Les dissimilarités NaN sont traitées comme des valeurs manquantes. La structure Options peut être créée avec statset et supporte Display, MaxIter, TolFun et TolX.

## 💡 Exemple



```matlab
X = [0 0; 1 0; 0 2; 2 2];
D = pdist(X);
[Y, stress, disparities] = mdscale(D, 2)
```


## 🔗 Voir aussi

[cmdscale](../../statistics/8_dimension_reduction_feature_selection/cmdscale.md), [pdist](../../statistics/7_clustering_anomaly_detection/pdist.md), [squareform](../../statistics/7_clustering_anomaly_detection/squareform.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
