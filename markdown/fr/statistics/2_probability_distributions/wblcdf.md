# wblcdf

Fonction de répartition Weibull

## 📝 Syntaxe

- p = wblcdf(x)
- p = wblcdf(x, a)
- p = wblcdf(x, a, b)
- p = wblcdf(x, a, b, 'upper')

## 📥 Argument d'entrée

- x - scalaire réel ou tableau : valeurs.
- a - scalaire positif ou tableau : paramètre d'échelle. La valeur par défaut est 1.
- b - scalaire positif ou tableau : paramètre de forme. La valeur par défaut est 1.
- 'upper' - option pour retourner la probabilité de queue supérieure.

## 📤 Argument de sortie

- p - tableau : valeurs de probabilité.

## 📄 Description


<b>wblcdf</b> évalue les probabilités cumulées Weibull élément par élément.

## 💡 Exemple



```matlab
x = [0 2 4];
p = wblcdf(x, 2, 3);
```


## 🔗 Voir aussi

[wblpdf](../../statistics/2_probability_distributions/wblpdf.md), [wblinv](../../statistics/2_probability_distributions/wblinv.md), [wblrnd](../../statistics/2_probability_distributions/wblrnd.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
