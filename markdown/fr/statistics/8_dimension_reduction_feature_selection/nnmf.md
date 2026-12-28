# nnmf

Factorisation de matrice non négative.

## 📝 Syntaxe

- [W, H] = nnmf(A, k)
- [W, H] = nnmf(A, k, Name, Value)
- [W, H, D] = nnmf(...)

## 📄 Description


<b>nnmf</b> factorise la matrice non négative A en deux facteurs non négatifs W et H afin que W\*H approxime A. 

Les options nom-valeur supportées sont Algorithm, W0, H0, Options et Replicates. Algorithm peut être als ou mult. La structure Options peut être créée avec statset et supporte Display, MaxIter, TolFun et TolX. 

Les lignes de H sont normalisées a une longueur unitaire et les colonnes de W sont ordonnées par longueur décroissante. D est le résidu quadratique moyen.

## 💡 Exemple



```matlab
A = rand(20, 10);
[W, H, D] = nnmf(A, 3)
```


## 🔗 Voir aussi

[pca](../../statistics/8_dimension_reduction_feature_selection/pca.md), [statset](../../statistics/9_design_of_experiments/statset.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
