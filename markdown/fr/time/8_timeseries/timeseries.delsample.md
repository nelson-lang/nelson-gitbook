# timeseries.delsample

Supprime des échantillons d'un objet timeseries.

## 📝 Syntaxe

- tsOut = delsample(ts, 'Index', indices)
- tsOut = delsample(ts, 'Time', times)

## 📥 Argument d'entrée

- ts - Objet timeseries en entrée.
- indices - Indices d'échantillons à supprimer.
- times - Temps d'échantillon à supprimer.

## 📤 Argument de sortie

- tsOut - Objet timeseries en sortie avec les échantillons supprimés.

## 📄 Description


<b>delsample</b> Supprime les échantillons sélectionnés par indice ou par valeurs temporelles exactes.

## 💡 Exemple


```matlab
ts = timeseries([1; 2; 3], [10; 11; 12]);
ts = delsample(ts, 'Index', 2);
ts.Data

```


## 🔗 Voir aussi

[timeseries](../../time/8_timeseries/timeseries.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
