# binopdf

Fonction de masse binomiale

## 📝 Syntaxe

- y = binopdf(x, n, p)

## 📥 Argument d'entrée

- x - tableau numérique réel.
- n - nombre entier non négatif d'essais.
- p - probabilité de succès dans [0,1].

## 📤 Argument de sortie

- y - valeurs de masse de probabilité.

## 📄 Description


<b>binopdf</b> calcule les valeurs de masse de probabilité binomiale.

## 💡 Exemple



```matlab
x = 0:10;
y = binopdf(x, 10, 0.4);
```


## 🔗 Voir aussi

[binocdf](../../statistics/2_probability_distributions/binocdf.md), [binoinv](../../statistics/2_probability_distributions/binoinv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
