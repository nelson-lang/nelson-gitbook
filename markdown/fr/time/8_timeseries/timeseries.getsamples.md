# timeseries.getsamples

Renvoie un sous-ensemble timeseries par indice.

## 📝 Syntaxe

- tsOut = getsamples(ts, indices)

## 📥 Argument d'entrée

- ts - Objet timeseries en entrée.
- indices - Indices d'échantillons à conserver.

## 📤 Argument de sortie

- tsOut - Sous-ensemble timeseries avec les échantillons sélectionnés.

## 📄 Description


<b>getsamples</b> Sélectionne des échantillons et préserve les événements et les métadonnées.

## 💡 Exemple


```matlab
ts = timeseries([10; 20; 30], [1; 2; 3]);
ts2 = getsamples(ts, 2:3);
ts2.Time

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
