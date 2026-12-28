# timeseries.delevent

Supprime un événement d'un objet timeseries.

## 📝 Syntaxe

- tsOut = delevent(ts, eventName)

## 📥 Argument d'entrée

- ts - Objet timeseries en entrée.
- eventName - Nom de l'événement à supprimer.

## 📤 Argument de sortie

- tsOut - Objet timeseries en sortie avec l'événement supprimé.

## 📄 Description


<b>delevent</b> Supprime de la liste Events les événements nommés correspondants.

## 💡 Exemple


```matlab
ts = timeseries([1; 2; 3], [10; 11; 12]);
ts = addevent(ts, tsdata.event('middle', 11));
ts = delevent(ts, 'middle');
numel(ts.Events)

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
