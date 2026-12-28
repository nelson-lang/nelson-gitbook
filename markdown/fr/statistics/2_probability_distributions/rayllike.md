# rayllike

Log-vraisemblance négative Rayleigh

## 📝 Syntaxe

- nlogL = rayllike(b, x)
- [nlogL, avar] = rayllike(b, x, censoring, freq)

## 📥 Argument d'entrée

- b - scalaire positif : paramètre d'échelle.
- x - tableau réel non négatif fini non vide : données d'échantillon.
- censoring - tableau contenant les valeurs 0 ou 1 : indicateurs de censure à droite.
- freq - tableau de valeurs finies non négatives : fréquences des observations.

## 📤 Argument de sortie

- nlogL - scalaire : log-vraisemblance négative.
- avar - scalaire : variance approchée.

## 📄 Description


<b>rayllike</b> évalue la log-vraisemblance négative de la distribution Rayleigh.

## 💡 Exemple



```matlab
x = [0.5 1 2 3 5 8];
b = raylfit(x);
nlogL = rayllike(b, x);
```


## 🔗 Voir aussi

[raylfit](../../statistics/2_probability_distributions/raylfit.md), [raylpdf](../../statistics/2_probability_distributions/raylpdf.md), [raylcdf](../../statistics/2_probability_distributions/raylcdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
