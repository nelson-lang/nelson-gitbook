# mape

Erreur absolue moyenne en pourcentage.

## 📝 Syntaxe

- E = mape(F, A)
- E = mape(F, A, dim)
- E = mape(F, A, 'all')
- E = mape(..., nanflag)
- E = mape(..., 'Weights', w)

## 📥 Argument d'entrée

- F - valeurs prévues : un tableau single ou double.
- A - valeurs réelles : un tableau single ou double compatible avec <b>F</b>.
- dim - dimension de calcul, ou <b>'all'</b>.
- nanflag - <b>'includenan'</b> (par défaut) ou <b>'omitnan'</b>.
- w - poids donnés avec <b>'Weights'</b> : un vecteur le long de <b>dim</b> ou un tableau de la taille des données.

## 📤 Argument de sortie

- E - l'erreur absolue moyenne en pourcentage le long de <b>dim</b>.

## 📄 Description


<b>E = mape(F, A)</b> renvoie <b>100 \* mean(abs((A - F) ./ A))</b> le long de la première dimension de taille différente de 1. Une valeur réelle nulle avec une erreur non nulle donné <b>Inf</b>. 

Les options de dimension, <b>'all'</b>, <b>nanflag</b> et <b>'Weights'</b> fonctionnent comme pour <b>rmse</b>.

## 💡 Exemple



```matlab
mape([1 2 4], [1 2 3])
```


## 🔗 Voir aussi

[rmse](../../statistics/1_descriptive_statistics_visualization/rmse.md), [mean](../../statistics/1_descriptive_statistics_visualization/mean.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
