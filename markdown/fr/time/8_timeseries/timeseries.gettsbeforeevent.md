# timeseries.gettsbeforeevent

Renvoie les échantillons avant un événement.

## 📝 Syntaxe

- tsOut = gettsbeforeevent(ts, eventName)

## 📥 Argument d'entrée

- ts - Objet timeseries en entrée.
- eventName - Nom d'un événement dans ts.Events.

## 📤 Argument de sortie

- tsOut - Objet timeseries en sortie contenant les échantillons sélectionnés.

## 📄 Description


<b>gettsbeforeevent</b> Recherche l'événement nommé et conserve les échantillons dont le temps est inférieur au temps de l'événement.

## 💡 Exemple


```matlab
ts = timeseries([1; 2; 3], [10; 11; 12]);
ts = addevent(ts, tsdata.event('middle', 11));
gettsbeforeevent(ts, 'middle').Data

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
