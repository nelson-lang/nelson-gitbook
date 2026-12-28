# rmse

Erreur quadratique moyenne.

## 📝 Syntaxe

- E = rmse(F, A)
- E = rmse(F, A, dim)
- E = rmse(F, A, 'all')
- E = rmse(..., nanflag)
- E = rmse(..., 'Weights', w)

## 📥 Argument d'entrée

- F - valeurs prévues : un tableau single ou double.
- A - valeurs réelles : un tableau single ou double compatible avec <b>F</b>.
- dim - dimension de calcul, ou <b>'all'</b>.
- nanflag - <b>'includenan'</b> (par défaut) ou <b>'omitnan'</b>.
- w - poids donnés avec <b>'Weights'</b> : un vecteur le long de <b>dim</b> ou un tableau de la taille des données.

## 📤 Argument de sortie

- E - l'erreur quadratique moyenne le long de <b>dim</b>, en single si une entrée est single.

## 📄 Description


<b>E = rmse(F, A)</b> renvoie <b>sqrt(mean(abs(F - A).^2))</b> le long de la première dimension de taille différente de 1. <b>F</b> et <b>A</b> suivent l'expansion implicite. 

Avec <b>'Weights', w</b>, la moyenne est pondérée : <b>sqrt(sum(w .\* abs(F - A).^2) / sum(w))</b>. <b>'omitnan'</b> ignore les erreurs <b>NaN</b> et leurs poids.

## 💡 Exemple



```matlab
rmse([1 2 3], [1 2 4])
rmse([1 2; 3 4], [2 2; 3 6], 2)
```


## 🔗 Voir aussi

[mape](../../statistics/1_descriptive_statistics_visualization/mape.md), [mean](../../statistics/1_descriptive_statistics_visualization/mean.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
