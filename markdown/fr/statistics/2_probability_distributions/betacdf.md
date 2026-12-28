# betacdf

Fonction de répartition beta

## 📝 Syntaxe

- p = betacdf(x, a, b)
- p = betacdf(x, a, b, 'upper')

## 📥 Argument d'entrée

- x - tableau numérique réel.
- a - premier paramètre de forme positif.
- b - second paramètre de forme positif.

## 📤 Argument de sortie

- p - probabilités cumulées ou de queue supérieure.

## 📄 Description


<b>betacdf</b> calculé par défaut les probabilités de queue inférieure beta et les probabilités de queue supérieure avec <b>'upper'</b>.

## 💡 Exemple



```matlab
x = [0 0.1 0.5 0.9 1];
p = betacdf(x, 2, 5);
q = betacdf(x, 2, 5, 'upper');
```


## 🔗 Voir aussi

[betapdf](../../statistics/2_probability_distributions/betapdf.md), [betainv](../../statistics/2_probability_distributions/betainv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
