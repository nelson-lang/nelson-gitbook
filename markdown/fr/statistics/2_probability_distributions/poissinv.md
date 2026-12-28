# poissinv

Fonction de répartition inverse de Poisson

## 📝 Syntaxe

- x = poissinv(y, lambda)

## 📥 Argument d'entrée

- y - tableau numérique réel de probabilités.
- lambda - paramètre de taux non négatif.

## 📤 Argument de sortie

- x - plus petites valeurs entières dont les probabilités cumulées sont au moins y.

## 📄 Description


<b>poissinv</b> calcule les probabilités inversés de queue inférieure de Poisson.

## 💡 Exemple



```matlab
y = [0.025 0.5 0.975];
x = poissinv(y, 4);
```


## 🔗 Voir aussi

[poisscdf](../../statistics/2_probability_distributions/poisscdf.md), [poisspdf](../../statistics/2_probability_distributions/poisspdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
