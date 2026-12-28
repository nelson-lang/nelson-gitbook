# logncdf

Fonction de répartition lognormale

## 📝 Syntaxe

- p = logncdf(x)
- p = logncdf(x, mu, sigma)
- [p, pLo, pUp] = logncdf(x, mu, sigma, pCov)
- p = logncdf(..., 'upper')

## 📥 Argument d'entrée

- x - scalaire réel ou tableau : valeurs.
- mu - scalaire réel ou tableau : moyenne des valeurs logarithmiques.
- sigma - scalaire positif ou tableau : écart-type des valeurs logarithmiques.
- pCov - matrice de covariance 2 par 2 pour les bornes de confiance.

## 📤 Argument de sortie

- p - tableau : probabilités cumulées.
- pLo - tableau : bornes de confiance inférieures.
- pUp - tableau : bornes de confiance supérieures.

## 📄 Description


<b>logncdf</b> évalue les probabilités cumulées lognormales élément par élément.

## 💡 Exemple



```matlab
p = logncdf([0 1 exp(1)]);
q = logncdf(exp(10), 'upper');
```


## 🔗 Voir aussi

[lognpdf](../../statistics/2_probability_distributions/lognpdf.md), [logninv](../../statistics/2_probability_distributions/logninv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
