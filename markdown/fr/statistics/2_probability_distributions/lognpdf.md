# lognpdf

Densité de probabilité lognormale

## 📝 Syntaxe

- y = lognpdf(x)
- y = lognpdf(x, mu)
- y = lognpdf(x, mu, sigma)

## 📥 Argument d'entrée

- x - scalaire réel ou tableau : valeurs.
- mu - scalaire réel ou tableau : moyenne des valeurs logarithmiques. La valeur par défaut est 0.
- sigma - scalaire positif ou tableau : écart-type des valeurs logarithmiques. La valeur par défaut est 1.

## 📤 Argument de sortie

- y - tableau : valeurs de densité.

## 📄 Description


<b>lognpdf</b> évalue les densités lognormales élément par élément.

## 💡 Exemple



```matlab
x = [0 1 exp(1)];
y = lognpdf(x, 0, 1);
```


## 🔗 Voir aussi

[logncdf](../../statistics/2_probability_distributions/logncdf.md), [logninv](../../statistics/2_probability_distributions/logninv.md), [lognrnd](../../statistics/2_probability_distributions/lognrnd.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
