# gevcdf

Fonction de répartition de loi extrême généralisée

## 📝 Syntaxe

- p = gevcdf(x, k, sigma, mu)
- p = gevcdf(x, k, sigma, mu, 'upper')

## 📥 Argument d'entrée

- x - tableau réel : valeurs.
- k - tableau réel : paramètre de forme.
- sigma - tableau réel positif : paramètre d'échelle.
- mu - tableau réel : paramètre de position.

## 📤 Argument de sortie

- p - tableau : probabilités cumulées.

## 📄 Description


<b>gevcdf</b> calcule les probabilités de queue inférieure par défaut et de queue supérieure avec <b>'upper'</b>.

## 💡 Exemple



```matlab
x = [-2 -1 0 1 2];
p = gevcdf(x, 0.2, 1, 0);
```


## 🔗 Voir aussi

[gevpdf](../../statistics/2_probability_distributions/gevpdf.md), [gevinv](../../statistics/2_probability_distributions/gevinv.md), [gevrnd](../../statistics/2_probability_distributions/gevrnd.md), [gevstat](../../statistics/2_probability_distributions/gevstat.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
