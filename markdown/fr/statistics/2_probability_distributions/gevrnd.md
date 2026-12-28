# gevrnd

Nombres aléatoires de loi extrême généralisée

## 📝 Syntaxe

- r = gevrnd(k, sigma, mu)
- r = gevrnd(k, sigma, mu, sz)
- r = gevrnd(k, sigma, mu, sz1, ..., szN)

## 📥 Argument d'entrée

- k - tableau réel : paramètre de forme.
- sigma - tableau réel positif : paramètre d'échelle.
- mu - tableau réel : paramètre de position.

## 📤 Argument de sortie

- r - tableau : valeurs aléatoires.

## 📄 Description


<b>gevrnd</b> génère des valeurs aléatoires de loi extrême généralisée.

## 💡 Exemple



```matlab
r = gevrnd(0.2, 1, 0, 2, 3);
```


## 🔗 Voir aussi

[gevpdf](../../statistics/2_probability_distributions/gevpdf.md), [gevcdf](../../statistics/2_probability_distributions/gevcdf.md), [gevinv](../../statistics/2_probability_distributions/gevinv.md), [gevstat](../../statistics/2_probability_distributions/gevstat.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
