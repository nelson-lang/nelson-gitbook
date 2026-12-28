# tscollection.vertcat

Fonction pour objets de série temporelle.

## 📝 Syntaxe

- vertcat(...)

## 📄 Description


<b>vertcat</b> opère sur les objets timeseries, tscollection ou les métadonnées tsdata.

## 💡 Exemple


```matlab
ts1 = timeseries([1], [10], 'Name', 'speed');
ts2 = timeseries([2], [11], 'Name', 'speed');
tsc = [tscollection(ts1); tscollection(ts2)];
tsc.Time

```


## 🔗 Voir aussi

[timeseries](../../time/8_timeseries/timeseries.md), [tscollection](../../time/8_timeseries/tscollection.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
