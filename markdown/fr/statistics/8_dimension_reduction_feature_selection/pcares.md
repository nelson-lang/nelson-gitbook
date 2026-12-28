# pcares

Résidus d'une analyse en composantes principales.

## 📝 Syntaxe

- residuals = pcares(X, NumComponents)
- [residuals, reconstructed] = pcares(X, NumComponents)

## 📄 Description


<b>pcares</b> retourne les résidus obtenus en conservant le nombre demande de composantes principales de la matrice de données X. 

La sortie reconstructed est l'approximation de X de dimension réduite, et residuals est égal à X moins reconstructed.

## 💡 Exemple



```matlab
X = [1 2; 3 4; 5 8; 7 11];
[residuals, reconstructed] = pcares(X, 1)
```


## 🔗 Voir aussi

[pca](../../statistics/8_dimension_reduction_feature_selection/pca.md), [pcacov](../../statistics/8_dimension_reduction_feature_selection/pcacov.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
