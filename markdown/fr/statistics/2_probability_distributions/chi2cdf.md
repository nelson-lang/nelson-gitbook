# chi2cdf

Fonction de répartition chi-square

## 📝 Syntaxe

- p = chi2cdf(x, v)
- p = chi2cdf(x, v, 'upper')

## 📥 Argument d'entrée

- x - tableau numérique réel : valeurs ou la distribution est évaluée.
- v - tableau numérique réel positif ou scalaire : degrés de liberté.

## 📤 Argument de sortie

- p - probabilités cumulées ou probabilités de queue supérieure.

## 📄 Description


<b>chi2cdf</b> calcule les probabilités chi-square de queue inférieure par défaut et de queue supérieure avec <b>'upper'</b>.

## 💡 Exemple



```matlab
x = [0.5 1 2 5];
p = chi2cdf(x, 4);
q = chi2cdf(x, 4, 'upper');
```


## 🔗 Voir aussi

[chi2pdf](../../statistics/2_probability_distributions/chi2pdf.md), [chi2inv](../../statistics/2_probability_distributions/chi2inv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
