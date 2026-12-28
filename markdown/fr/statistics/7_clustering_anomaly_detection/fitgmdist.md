# fitgmdist

Ajuster une distribution de mélange gaussien.

## 📝 Syntaxe

- gm = fitgmdist(X, k)
- gm = fitgmdist(X, k, Name, Value)

## 📄 Description


<b>fitgmdist</b> ajuste un modèle de mélange gaussien a <b>k</b> composantes aux lignes de <b>X</b> avec l'algorithme espérance-maximisation. 

Les arguments nom-valeur incluent Start, Replicates, RegularizationValue, CovarianceType, SharedCovariance, MaxIter, TolFun et Options.

## 💡 Exemple

Ajuster et classer un mélange simple.

```matlab
X = [0; 1; 10; 11];
gm = fitgmdist(X, 2, 'Start', [1; 1; 2; 2]);
idx = cluster(gm, X)
```


## 🔗 Voir aussi

[gmdistribution](../../statistics/7_clustering_anomaly_detection/gmdistribution.md), [kmeans](../../statistics/7_clustering_anomaly_detection/kmeans.md), [clusterdata](../../statistics/7_clustering_anomaly_detection/clusterdata.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
