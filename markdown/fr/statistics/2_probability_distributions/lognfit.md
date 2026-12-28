# lognfit

Estimations des paramètres lognormaux

## 📝 Syntaxe

- phat = lognfit(x)
- [phat, pci] = lognfit(x, alpha)
- [phat, pci] = lognfit(x, alpha, censoring, freq)
- [phat, pci] = lognfit(x, alpha, censoring, freq, options)

## 📥 Argument d'entrée

- x - vecteur ou matrice réel positif fini non vide : données d'échantillon.
- alpha - scalaire dans l'intervalle [0, 1] : niveau de signification. La valeur par défaut est 0.05.
- censoring - tableau contenant les valeurs 0 ou 1 : indicateurs de censure à droite.
- freq - tableau de valeurs finies non négatives : fréquences des observations.
- options - structure scalaire : options d'ajustement. MaxIter et TolX sont utilisés s'ils sont fournis.

## 📤 Argument de sortie

- phat - tableau : estimations des paramètres mu et sigma.
- pci - tableau : intervalles de confiance des estimations.

## 📄 Description


<b>lognfit</b> estime les paramètres de la distribution lognormale.

## 💡 Exemple



```matlab
x = [0.5 1 2 3 5 8];
[phat, pci] = lognfit(x);
```


## 🔗 Voir aussi

[lognlike](../../statistics/2_probability_distributions/lognlike.md), [lognpdf](../../statistics/2_probability_distributions/lognpdf.md), [logncdf](../../statistics/2_probability_distributions/logncdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
