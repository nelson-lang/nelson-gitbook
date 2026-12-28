# tsdata.event

Fonction pour objets de série temporelle.

## 📝 Syntaxe

- event(...)

## 📄 Description


<b>event</b> opère sur les objets timeseries, tscollection ou les métadonnées tsdata.

## 💡 Exemple


```matlab
morning = tsdata.event('AMCommute', 2);
morning.Units = 'hours';
morning.Time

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
