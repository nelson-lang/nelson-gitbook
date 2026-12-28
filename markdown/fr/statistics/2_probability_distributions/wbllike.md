# wbllike

Oppose de la log-vraisemblance de la loi Weibull

## 📝 Syntaxe

- nlogL = wbllike(params, x)
- [nlogL, avar] = wbllike(params, x, censoring, freq)

## 📥 Argument d'entrée

- params - vecteur à deux éléments : paramètres d'échelle et de forme.
- x - tableau réel positif fini non vide : données d'échantillon.
- censoring - tableau contenant des valeurs 0 ou 1 : indicateurs de censure à droite.
- freq - tableau de valeurs finies non négatives : fréquences d'observation.

## 📤 Argument de sortie

- nlogL - scalaire : oppose de la log-vraisemblance.
- avar - tableau 2-par-2 : matrice de covariance approchée.

## 📄 Description


<b>wbllike</b> évalue l'oppose de la log-vraisemblance de la loi Weibull.

## 💡 Exemple



```matlab
x = [0.5 1 2 3 5 8];
phat = wblfit(x);
nlogL = wbllike(phat, x);
```


## 🔗 Voir aussi

[wblfit](../../statistics/2_probability_distributions/wblfit.md), [wblpdf](../../statistics/2_probability_distributions/wblpdf.md), [wblcdf](../../statistics/2_probability_distributions/wblcdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
