# betainv

Fonction de répartition inverse beta

## 📝 Syntaxe

- x = betainv(p, a, b)

## 📥 Argument d'entrée

- p - tableau numérique réel de probabilités.
- a - premier paramètre de forme positif.
- b - second paramètre de forme positif.

## 📤 Argument de sortie

- x - valeurs inversés de queue inférieure beta.

## 📄 Description


<b>betainv</b> calcule les probabilités inversés de queue inférieure beta.

## 💡 Exemple



```matlab
p = [0.025 0.5 0.975];
x = betainv(p, 2, 5);
```


## 🔗 Voir aussi

[betacdf](../../statistics/2_probability_distributions/betacdf.md), [betapdf](../../statistics/2_probability_distributions/betapdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
