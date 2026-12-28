# binocdf

Fonction de répartition binomiale

## 📝 Syntaxe

- p = binocdf(x, n, prob)
- p = binocdf(x, n, prob, 'upper')

## 📥 Argument d'entrée

- x - tableau numérique réel.
- n - nombre entier non négatif d'essais.
- prob - probabilité de succès dans [0,1].

## 📤 Argument de sortie

- p - probabilités cumulées ou de queue supérieure.

## 📄 Description


<b>binocdf</b> calculé par défaut les probabilités de queue inférieure binomiale et les probabilités de queue supérieure avec <b>'upper'</b>.

## 💡 Exemple



```matlab
x = 0:10;
p = binocdf(x, 10, 0.4);
q = binocdf(x, 10, 0.4, 'upper');
```


## 🔗 Voir aussi

[binopdf](../../statistics/2_probability_distributions/binopdf.md), [binoinv](../../statistics/2_probability_distributions/binoinv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
