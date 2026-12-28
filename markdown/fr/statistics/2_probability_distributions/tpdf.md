# tpdf

Densité de probabilité de Student t

## 📝 Syntaxe

- y = tpdf(x, v)

## 📥 Argument d'entrée

- x - tableau numérique réel : valeurs ou la distribution est évaluée.
- v - tableau numérique réel positif ou scalaire : degrés de liberté.

## 📤 Argument de sortie

- y - valeurs de densité de probabilité.

## 📄 Description


<b>tpdf</b> calcule les valeurs de densité de probabilité de Student t. Les entrées scalaires sont étendues a la taille des tableaux.

## 💡 Exemple



```matlab
x = [-3 -1 0 1 3];
y = tpdf(x, 5);
```


## 🔗 Voir aussi

[tcdf](../../statistics/2_probability_distributions/tcdf.md), [tinv](../../statistics/2_probability_distributions/tinv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
