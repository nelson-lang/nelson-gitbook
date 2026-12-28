# raylcdf

Fonction de répartition Rayleigh

## 📝 Syntaxe

- p = raylcdf(x, b)
- p = raylcdf(x, b, 'upper')

## 📥 Argument d'entrée

- x - scalaire réel ou tableau : valeurs.
- b - scalaire positif ou tableau : paramètre d'échelle.

## 📤 Argument de sortie

- p - tableau : probabilités cumulées.

## 📄 Description


<b>raylcdf</b> évalue les probabilités cumulées Rayleigh élément par élément.

## 💡 Exemple



```matlab
p = raylcdf([0 2 4], 2);
q = raylcdf([0 2 4], 2, 'upper');
```


## 🔗 Voir aussi

[raylpdf](../../statistics/2_probability_distributions/raylpdf.md), [raylinv](../../statistics/2_probability_distributions/raylinv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
