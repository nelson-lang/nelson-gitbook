# probplot

Trace de probabilité.

## 📝 Syntaxe

- probplot(y)
- probplot(y, cens)
- probplot(y, cens, freq)
- probplot(dist, ...)
- probplot(..., 'noref')
- h = probplot(...)

## 📄 Description


<b>probplot</b> crée un trace de probabilité pour des données d'échantillon. 

La distribution par défaut est normale. Les noms de distribution pris en charge incluent normal, exponential, extrême value, half normal, lognormal, logistic, loglogistic, rayleigh et weibull. La valeur retournée contient les handles des lignes des points et, sauf avec noref, les lignes de référence.

## 💡 Exemple



```matlab
x = randn(100, 1);
probplot(x)
```
<img src="probplot.svg" align="middle"/>


## 🔗 Voir aussi

[qqplot](../../statistics/1_descriptive_statistics_visualization/qqplot.md), [ecdf](../../statistics/1_descriptive_statistics_visualization/ecdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
