# geofit

Estimation de probabilité géométrique

## 📝 Syntaxe

- pHat = geofit(x)
- [pHat, pCI] = geofit(x, alpha)

## 📥 Argument d'entrée

- x - vecteur ou matrice réel non vide d'entiers finis positifs ou nuls : nombres d'échecs avant succès.
- alpha - scalaire dans l'intervalle [0, 1] : niveau de signification. La valeur par défaut est 0.05.

## 📤 Argument de sortie

- pHat - tableau : estimations de probabilité de succès.
- pCI - tableau : intervalles de confiance des estimations.

## 📄 Description


<b>geofit</b> estime la probabilité de succès de la loi géométrique.

## 💡 Exemple



```matlab
x = [0 1 2 3 5 8];
[pHat, pCI] = geofit(x);
```


## 🔗 Voir aussi

[geolike](../../statistics/2_probability_distributions/geolike.md), [geopdf](../../statistics/2_probability_distributions/geopdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
