# expfit

Estimation de la moyenne exponentielle

## 📝 Syntaxe

- phat = expfit(x)
- [phat, pci] = expfit(x, alpha)
- [phat, pci] = expfit(x, alpha, censoring, freq)
- [phat, pci] = expfit(x, alpha, censoring, freq, options)

## 📥 Argument d'entrée

- x - vecteur ou matrice réel non vide de valeurs finies positives ou nulles : données observées.
- alpha - scalaire dans l'intervalle [0, 1] : niveau de signification. La valeur par défaut est 0.05.
- censoring - tableau contenant des valeurs 0 ou 1 : indicateurs de censure à droite.
- freq - tableau de valeurs finies positives ou nulles : fréquences d'observation.
- options - structure créée par statset. MaxIter et TolX sont validés pour compatibilité.

## 📤 Argument de sortie

- phat - tableau : estimations du paramètre de moyenne.
- pci - tableau : intervalles de confiance des estimations.

## 📄 Description


<b>expfit</b> estime le paramètre de moyenne de la loi exponentielle.

## 💡 Exemple



```matlab
x = [0.5 1 2 3 5 8];
[phat, pci] = expfit(x);
```


## 🔗 Voir aussi

[explike](../../statistics/2_probability_distributions/explike.md), [exppdf](../../statistics/2_probability_distributions/exppdf.md), [expcdf](../../statistics/2_probability_distributions/expcdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
