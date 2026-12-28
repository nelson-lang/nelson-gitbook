# fcdf

Fonction de répartition F

## 📝 Syntaxe

- p = fcdf(x, v1, v2)
- p = fcdf(x, v1, v2, 'upper')

## 📥 Argument d'entrée

- x - tableau numérique réel : valeurs ou la distribution est évaluée.
- v1 - tableau numérique réel positif ou scalaire : degrés de liberté du numérateur.
- v2 - tableau numérique réel positif ou scalaire : degrés de liberté du dénominateur.

## 📤 Argument de sortie

- p - probabilités cumulées ou probabilités de queue supérieure.

## 📄 Description


<b>fcdf</b> calculé par défaut les probabilités de queue inférieure de la distribution F et les probabilités de queue supérieure avec <b>'upper'</b>.

## 💡 Exemple



```matlab
x = [0.5 1 2 5];
p = fcdf(x, 5, 20);
q = fcdf(x, 5, 20, 'upper');
```


## 🔗 Voir aussi

[fpdf](../../statistics/2_probability_distributions/fpdf.md), [finv](../../statistics/2_probability_distributions/finv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
