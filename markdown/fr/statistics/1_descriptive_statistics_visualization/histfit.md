# histfit

Histogramme avec courbe de distribution ajustée.

## 📝 Syntaxe

- histfit(data)
- histfit(data, nbins)
- histfit(data, nbins, dist)
- histfit(ax, ...)
- h = histfit(...)

## 📄 Description


<b>histfit</b> affiche un histogramme et superpose une courbe de densité ajustée, mise à l'échelle sur les comptes de l'histogramme. 

La distribution par défaut est normale. Les noms de distribution pris en charge incluent normal, kernel, exponential, gamma, beta, extrême value, half normal, lognormal, logistic, loglogistic, rayleigh et weibull.

## 💡 Exemple



```matlab
x = randn(100, 1);
histfit(x, 12)
```
<img src="histfit.svg" align="middle"/>


## 🔗 Voir aussi

[histogram](../../graphics/1_plots/4_data_distribution_plots/histogram.md), [ksdensity](../../statistics/1_descriptive_statistics_visualization/ksdensity.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
