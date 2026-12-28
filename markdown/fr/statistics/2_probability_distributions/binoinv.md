# binoinv

Fonction de répartition inverse binomiale

## 📝 Syntaxe

- x = binoinv(y, n, p)

## 📥 Argument d'entrée

- y - tableau numérique réel de probabilités.
- n - nombre entier non négatif d'essais.
- p - probabilité de succès dans [0,1].

## 📤 Argument de sortie

- x - plus petites valeurs entières dont les probabilités cumulées sont au moins y.

## 📄 Description


<b>binoinv</b> calcule les probabilités inversés de queue inférieure binomiale.

## 💡 Exemple



```matlab
y = [0.025 0.5 0.975];
x = binoinv(y, 10, 0.4);
```


## 🔗 Voir aussi

[binocdf](../../statistics/2_probability_distributions/binocdf.md), [binopdf](../../statistics/2_probability_distributions/binopdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
