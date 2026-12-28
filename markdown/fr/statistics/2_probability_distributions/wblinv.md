# wblinv

Inverse de la fonction de répartition Weibull

## 📝 Syntaxe

- x = wblinv(p)
- x = wblinv(p, a)
- x = wblinv(p, a, b)

## 📥 Argument d'entrée

- p - scalaire réel ou tableau : valeurs de probabilité.
- a - scalaire positif ou tableau : paramètre d'échelle. La valeur par défaut est 1.
- b - scalaire positif ou tableau : paramètre de forme. La valeur par défaut est 1.

## 📤 Argument de sortie

- x - tableau : valeurs de probabilité inverse.

## 📄 Description


<b>wblinv</b> évalue les probabilités cumulées inversés Weibull élément par élément.

## 💡 Exemple



```matlab
p = [0 0.5 0.9];
x = wblinv(p, 2, 3);
```


## 🔗 Voir aussi

[wblpdf](../../statistics/2_probability_distributions/wblpdf.md), [wblcdf](../../statistics/2_probability_distributions/wblcdf.md), [wblrnd](../../statistics/2_probability_distributions/wblrnd.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
