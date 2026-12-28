# logninv

Inverse de répartition lognormale

## 📝 Syntaxe

- x = logninv(p)
- x = logninv(p, mu, sigma)
- [x, xLo, xUp] = logninv(p, mu, sigma, pCov)

## 📥 Argument d'entrée

- p - probabilités dans [0, 1].
- mu - scalaire réel ou tableau : moyenne des valeurs logarithmiques.
- sigma - scalaire positif ou tableau : écart-type des valeurs logarithmiques.
- pCov - matrice de covariance 2 par 2 pour les bornes de confiance.

## 📤 Argument de sortie

- x - tableau : valeurs inversés cumulées.
- xLo - tableau : bornes de confiance inférieures.
- xUp - tableau : bornes de confiance supérieures.

## 📄 Description


<b>logninv</b> évalue les inversés lognormales élément par élément.

## 💡 Exemple



```matlab
p = [0.15865525393145707 0.5 0.8413447460685429];
x = logninv(p);
```


## 🔗 Voir aussi

[lognpdf](../../statistics/2_probability_distributions/lognpdf.md), [logncdf](../../statistics/2_probability_distributions/logncdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
