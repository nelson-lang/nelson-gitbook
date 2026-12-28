# poisscdf

Fonction de répartition de Poisson

## 📝 Syntaxe

- p = poisscdf(x, lambda)
- p = poisscdf(x, lambda, 'upper')

## 📥 Argument d'entrée

- x - tableau numérique réel.
- lambda - paramètre de taux non négatif.

## 📤 Argument de sortie

- p - probabilités cumulées ou de queue supérieure.

## 📄 Description


<b>poisscdf</b> calculé par défaut les probabilités de queue inférieure de Poisson et les probabilités de queue supérieure avec <b>'upper'</b>.

## 💡 Exemple



```matlab
x = 0:10;
p = poisscdf(x, 4);
q = poisscdf(x, 4, 'upper');
```


## 🔗 Voir aussi

[poisspdf](../../statistics/2_probability_distributions/poisspdf.md), [poissinv](../../statistics/2_probability_distributions/poissinv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
