# uniflike

Oppose de la log-vraisemblance uniforme continue

## 📝 Syntaxe

- nlogL = uniflike(params, x)
- [nlogL, avar] = uniflike(params, x, censoring, freq)

## 📥 Argument d'entrée

- params - vecteur à deux éléments contenant les bornes inférieure et supérieure.
- x - tableau réel non vide : données échantillon.
- censoring - tableau contenant les valeurs 0 ou 1. La valeur par défaut est un tableau de zéros.
- freq - tableau fini positif ou nul de fréquences d'observation. La valeur par défaut est un tableau de uns.

## 📤 Argument de sortie

- nlogL - scalaire : oppose de la log-vraisemblance.
- avar - matrice : estimation de covariance asymptotique.

## 📄 Description


<b>uniflike</b> retourne l'oppose de la log-vraisemblance pour des données de loi uniforme continue.

## 💡 Exemple



```matlab
x = [2 5 3 4];
[nlogL, avar] = uniflike([1 6], x);
```


## 🔗 Voir aussi

[unifit](../../statistics/2_probability_distributions/unifit.md), [unifpdf](../../statistics/2_probability_distributions/unifpdf.md), [unifcdf](../../statistics/2_probability_distributions/unifcdf.md), [unifrnd](../../statistics/2_probability_distributions/unifrnd.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
