# chi2pdf

Densité de probabilité chi-square

## 📝 Syntaxe

- y = chi2pdf(x, v)

## 📥 Argument d'entrée

- x - tableau numérique réel : valeurs ou la densité est évaluée.
- v - tableau numérique réel positif ou scalaire : degrés de liberté.

## 📤 Argument de sortie

- y - valeurs de densité.

## 📄 Description


<b>chi2pdf</b> calcule la densité de probabilité chi-square. Les entrées scalaires sont étendues aux tableaux.

## 💡 Exemple



```matlab
x = [0.5 1 2 5];
y = chi2pdf(x, 4);
```


## 🔗 Voir aussi

[chi2cdf](../../statistics/2_probability_distributions/chi2cdf.md), [chi2inv](../../statistics/2_probability_distributions/chi2inv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
