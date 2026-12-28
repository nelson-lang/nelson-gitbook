# evfit

Estimation des paramètres de la loi extrême value

## 📝 Syntaxe

- phat = evfit(x)
- [phat, pci] = evfit(x, alpha)
- [phat, pci] = evfit(x, alpha, censoring, freq)
- [phat, pci] = evfit(x, alpha, censoring, freq, options)

## 📥 Argument d'entrée

- x - vecteur ou matrice réel non vide : données d'échantillon.
- alpha - scalaire dans l'intervalle [0, 1] : niveau de signification. La valeur par défaut est 0.05.
- censoring - tableau contenant des valeurs 0 ou 1 : indicateurs de censure à droite.
- freq - tableau de valeurs finies non négatives : fréquences d'observation.
- options - structure scalaire : options acceptées pour compatibilité.

## 📤 Argument de sortie

- phat - tableau : estimations des paramètres de position et d'échelle.
- pci - tableau : intervalles de confiance des estimations.

## 📄 Description


<b>evfit</b> estime les paramètres de la loi extrême value.

## 💡 Exemple



```matlab
x = [-2 -1 0 1 2 3];
[phat, pci] = evfit(x);
```


## 🔗 Voir aussi

[evlike](../../statistics/2_probability_distributions/evlike.md), [evpdf](../../statistics/2_probability_distributions/evpdf.md), [evcdf](../../statistics/2_probability_distributions/evcdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
