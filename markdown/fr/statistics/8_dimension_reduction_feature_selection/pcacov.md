# pcacov

Analyse en composantes principales sur une matrice de covariance.

## 📝 Syntaxe

- coeff = pcacov(V)
- [coeff, latent] = pcacov(V)
- [coeff, latent, explained] = pcacov(V)

## 📄 Description


<b>pcacov</b> effectue une analyse en composantes principales sur une matrice de covariance carrée. 

Les coefficients sont retournés en colonnes, ordonnées par variance décroissante. Le vecteur latent contient les valeurs propres de V, et explained contient le pourcentage de variance totale représenté par chaque composante.

## 💡 Exemple



```matlab
V = [4 2; 2 3];
[coeff, latent, explained] = pcacov(V)
```


## 🔗 Voir aussi

[pca](../../statistics/8_dimension_reduction_feature_selection/pca.md), [cov](../../statistics/1_descriptive_statistics_visualization/cov.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
