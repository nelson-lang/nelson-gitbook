# qqplot

Trace quantile-quantile.

## 📝 Syntaxe

- qqplot(x)
- qqplot(x, y)
- qqplot(..., p)
- h = qqplot(...)

## 📄 Description


<b>qqplot</b> crée un trace quantile-quantile pour des données d'échantillon. 

Avec un échantillon, Nelson compare les quantiles de l'échantillon aux quantiles normaux standards. Avec deux échantillons, Nelson compare les quantiles empiriques des deux échantillons. La valeur retournée contient les handles des lignes pour les données, la ligne des quartiles et la ligne de référence extrapolée.

## 💡 Exemple



```matlab
x = randn(100, 1);
qqplot(x)
```
<img src="qqplot.svg" align="middle"/>


## 🔗 Voir aussi

[quantile](../../statistics/1_descriptive_statistics_visualization/quantile.md), [norminv](../../statistics/2_probability_distributions/norminv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
