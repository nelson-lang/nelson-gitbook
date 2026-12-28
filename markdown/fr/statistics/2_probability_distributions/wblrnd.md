# wblrnd

Nombres aléatoires Weibull

## 📝 Syntaxe

- r = wblrnd(a, b)
- r = wblrnd(a, b, sz)
- r = wblrnd(a, b, sz1, ..., szN)

## 📥 Argument d'entrée

- a - scalaire positif ou tableau : paramètre d'échelle.
- b - scalaire positif ou tableau : paramètre de forme.
- sz - scalaire, vecteur ou dimensions séparées par des virgules : taille de la sortie.

## 📤 Argument de sortie

- r - tableau : valeurs aléatoires.

## 📄 Description


<b>wblrnd</b> génère des valeurs aléatoires de loi Weibull.

## 💡 Exemple



```matlab
rng(0);
r = wblrnd(2, 3, 2, 3);
```


## 🔗 Voir aussi

[wblpdf](../../statistics/2_probability_distributions/wblpdf.md), [wblcdf](../../statistics/2_probability_distributions/wblcdf.md), [wblinv](../../statistics/2_probability_distributions/wblinv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
