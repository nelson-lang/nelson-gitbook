# timeseries.addevent

Ajoute un événement a un objet timeseries.

## 📝 Syntaxe

- tsOut = addevent(ts, eventObj)

## 📥 Argument d'entrée

- ts - Objet timeseries en entrée.
- eventObj - Événement crée avec tsdata.event.

## 📤 Argument de sortie

- tsOut - Objet timeseries en sortie avec l'événement ajouté.

## 📄 Description


<b>addevent</b> Ajoute un événement nomme a la liste Events d'un objet timeseries. Les temps des événements utilisent le même axe temporel que la série.

## 💡 Exemple


```matlab
ts = timeseries([1; 2; 3], [10; 11; 12], 'Name', 'speed');
ev = tsdata.event('middle', 11);
ts = addevent(ts, ev);
ts.Events(1).Name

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
