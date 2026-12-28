# raylfit

Estimation de l'échelle Rayleigh

## 📝 Syntaxe

- phat = raylfit(x)
- [phat, pci] = raylfit(x, alpha)
- [phat, pci] = raylfit(x, alpha, censoring, freq)

## 📥 Argument d'entrée

- x - vecteur ou matrice réel non négatif fini non vide : données d'échantillon.
- alpha - scalaire dans l'intervalle [0, 1] : niveau de signification. La valeur par défaut est 0.05.
- censoring - tableau contenant les valeurs 0 ou 1 : indicateurs de censure à droite.
- freq - tableau de valeurs finies non négatives : fréquences des observations.

## 📤 Argument de sortie

- phat - tableau : estimations du paramètre d'échelle.
- pci - tableau : intervalles de confiance des estimations.

## 📄 Description


<b>raylfit</b> estime le paramètre d'échelle de la distribution Rayleigh.

## 💡 Exemple



```matlab
x = [0.5 1 2 3 5 8];
[phat, pci] = raylfit(x);
```


## 🔗 Voir aussi

[rayllike](../../statistics/2_probability_distributions/rayllike.md), [raylpdf](../../statistics/2_probability_distributions/raylpdf.md), [raylcdf](../../statistics/2_probability_distributions/raylcdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
