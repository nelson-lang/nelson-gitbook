# fsrftest

Classement des prédicteurs avec des tests F de régression univaries.

## 📝 Syntaxe

- idx = fsrftest(X, y)
- [idx, scores] = fsrftest(X, y)
- [idx, scores] = fsrftest(X, y, Name, Value)

## 📄 Description


<b>fsrftest</b> classe les prédicteurs en appliquant un test F de régression independant à chaque colonne de X. 

Les options nom-valeur supportées sont CategoricalPredictors, NumBins, UseMissing et Weights. idx contient les indices des prédicteurs par score décroissant. scores contient un score par prédicteur.

## 💡 Exemple



```matlab
X = [1 0 3; 2 1 2; 3 0 1; 4 1 2; 5 0 3; 6 1 4];
y = [1; 2; 2; 4; 4; 7];
[idx, scores] = fsrftest(X, y, 'NumBins', 2)
```


## 🔗 Voir aussi

[relieff](../../statistics/8_dimension_reduction_feature_selection/relieff.md), [sequentialfs](../../statistics/8_dimension_reduction_feature_selection/sequentialfs.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
