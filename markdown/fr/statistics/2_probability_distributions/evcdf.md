# evcdf

Fonction de répartition de la loi extrême value

## 📝 Syntaxe

- p = evcdf(x)
- p = evcdf(x, mu)
- p = evcdf(x, mu, sigma)
- p = evcdf(x, mu, sigma, 'upper')

## 📥 Argument d'entrée

- x - scalaire ou tableau réel : valeurs.
- mu - scalaire ou tableau réel : paramètre de position. La valeur par défaut est 0.
- sigma - scalaire ou tableau positif : paramètre d'échelle. La valeur par défaut est 1.
- 'upper' - option pour retourner la probabilité de queue supérieure.

## 📤 Argument de sortie

- p - tableau : valeurs de probabilité.

## 📄 Description


<b>evcdf</b> évalue élément par élément les probabilités cumulées de la loi extrême value.

## 💡 Exemple



```matlab
x = [-2 -1 0 1 2];
p = evcdf(x, 0, 1);
```


## 🔗 Voir aussi

[evpdf](../../statistics/2_probability_distributions/evpdf.md), [evinv](../../statistics/2_probability_distributions/evinv.md), [evrnd](../../statistics/2_probability_distributions/evrnd.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
