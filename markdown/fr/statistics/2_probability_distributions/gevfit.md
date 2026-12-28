# gevfit

Estimation des paramètres de la loi extrême généralisée

## 📝 Syntaxe

- phat = gevfit(x)
- [phat, pci] = gevfit(x, alpha)
- [phat, pci] = gevfit(x, alpha, censoring, freq)
- [phat, pci] = gevfit(x, alpha, censoring, freq, options)

## 📥 Argument d'entrée

- x - vecteur ou matrice réel fini non vide : données d'échantillon.
- alpha - scalaire dans l'intervalle [0, 1] : niveau de signification. La valeur par défaut est 0.05.
- censoring - tableau contenant des valeurs 0 ou 1 : indicateurs de censure à droite.
- freq - tableau de valeurs finies non négatives : fréquences d'observation.
- options - structure scalaire : options d'estimation.

## 📤 Argument de sortie

- phat - tableau : estimations des paramètres de forme, d'échelle et de position.
- pci - tableau : intervalles de confiance des estimations.

## 📄 Description


<b>gevfit</b> estime les paramètres de la loi extrême généralisée.

## 💡 Exemple



```matlab
x = [-1.2 -0.4 0.1 0.8 1.5 2.8 4.0];
[phat, pci] = gevfit(x);
```


## 🔗 Voir aussi

[gevlike](../../statistics/2_probability_distributions/gevlike.md), [gevpdf](../../statistics/2_probability_distributions/gevpdf.md), [gevcdf](../../statistics/2_probability_distributions/gevcdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
