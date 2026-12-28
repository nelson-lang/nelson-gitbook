# gevstat

Moyenne et variance de loi extrême généralisée

## 📝 Syntaxe

- m = gevstat(k, sigma, mu)
- [m, v] = gevstat(k, sigma, mu)

## 📥 Argument d'entrée

- k - tableau réel : paramètre de forme.
- sigma - tableau réel positif : paramètre d'échelle.
- mu - tableau réel : paramètre de position.

## 📤 Argument de sortie

- m - tableau : moyennes.
- v - tableau : variances.

## 📄 Description


<b>gevstat</b> calcule la moyenne et la variance des lois extrêmes généralisées lorsqu'elles sont finies.

## 💡 Exemple



```matlab
[m, v] = gevstat([0 0.2], [1 1], [0 0]);
```


## 🔗 Voir aussi

[gevpdf](../../statistics/2_probability_distributions/gevpdf.md), [gevcdf](../../statistics/2_probability_distributions/gevcdf.md), [gevinv](../../statistics/2_probability_distributions/gevinv.md), [gevrnd](../../statistics/2_probability_distributions/gevrnd.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
