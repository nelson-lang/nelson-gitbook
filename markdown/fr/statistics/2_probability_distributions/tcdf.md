# tcdf

Fonction de répartition de Student t

## 📝 Syntaxe

- p = tcdf(x, v)
- p = tcdf(x, v, 'upper')

## 📥 Argument d'entrée

- x - tableau numérique réel : valeurs ou la distribution est évaluée.
- v - tableau numérique réel positif ou scalaire : degrés de liberté.

## 📤 Argument de sortie

- p - probabilités cumulées ou probabilités de queue supérieure.

## 📄 Description


<b>tcdf</b> calculé par défaut les probabilités de queue inférieure de Student t et les probabilités de queue supérieure avec <b>'upper'</b>.

## 💡 Exemple



```matlab
x = [-3 -1 0 1 3];
p = tcdf(x, 5);
q = tcdf(x, 5, 'upper');
```


## 🔗 Voir aussi

[tpdf](../../statistics/2_probability_distributions/tpdf.md), [tinv](../../statistics/2_probability_distributions/tinv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
