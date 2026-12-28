# normfit

Estimation de la moyenne et de l'écart type normaux

## 📝 Syntaxe

- [muhat, sigmahat] = normfit(x)
- [muhat, sigmahat, muci, sigmaci] = normfit(x, alpha)
- [muhat, sigmahat, muci, sigmaci] = normfit(x, alpha, censoring, freq)
- [muhat, sigmahat, muci, sigmaci] = normfit(x, alpha, censoring, freq, options)

## 📥 Argument d'entrée

- x - vecteur ou matrice réel non vide de valeurs finies : données observées.
- alpha - scalaire dans l'intervalle [0, 1] : niveau de signification. La valeur par défaut est 0.05.
- censoring - tableau contenant des valeurs 0 ou 1 : indicateurs de censure à droite.
- freq - tableau de valeurs finies positives ou nulles : fréquences d'observation.
- options - structure créée par statset. MaxIter et TolX contrôlent l'optimisation avec données censurées.

## 📤 Argument de sortie

- muhat - tableau : estimations de moyenne.
- sigmahat - tableau : estimations d'écart type.
- muci - tableau : intervalles de confiance des estimations de moyenne.
- sigmaci - tableau : intervalles de confiance des estimations d'écart type.

## 📄 Description


<b>normfit</b> estime les paramètres de moyenne et d'écart type de la loi normale.

## 💡 Exemple



```matlab
x = [-2 -1 0 1 3 5];
[muhat, sigmahat] = normfit(x);
```


## 🔗 Voir aussi

[normlike](../../statistics/2_probability_distributions/normlike.md), [normpdf](../../statistics/2_probability_distributions/normpdf.md), [normcdf](../../statistics/2_probability_distributions/normcdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
