# gevinv

Inverse de répartition de loi extrême généralisée

## 📝 Syntaxe

- x = gevinv(p, k, sigma, mu)

## 📥 Argument d'entrée

- p - tableau réel dans [0, 1] : probabilités.
- k - tableau réel : paramètre de forme.
- sigma - tableau réel positif : paramètre d'échelle.
- mu - tableau réel : paramètre de position.

## 📤 Argument de sortie

- x - tableau : quantiles.

## 📄 Description


<b>gevinv</b> calcule les quantiles de loi extrême généralisée élément par élément.

## 💡 Exemple



```matlab
p = [0.1 0.5 0.9];
x = gevinv(p, 0.2, 1, 0);
```


## 🔗 Voir aussi

[gevpdf](../../statistics/2_probability_distributions/gevpdf.md), [gevcdf](../../statistics/2_probability_distributions/gevcdf.md), [gevrnd](../../statistics/2_probability_distributions/gevrnd.md), [gevstat](../../statistics/2_probability_distributions/gevstat.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
