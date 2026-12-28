# timerange

Intervalle temporel pour indexer les lignes d'un timetable.

## 📝 Syntaxe

- S = timerange(startTime, endTime)
- S = timerange(startTime, endTime, intervalType)
- S = timerange(timePeriod, datetimeUnit)

## 📥 Argument d'entrée

- startTime, endTime - Bornes datetime, duration ou texte scalaire.
- intervalType - 'openright', 'closedleft', 'openleft', 'closedright', 'open' ou 'closed'.
- datetimeUnit - Unité calendaire utilisée pour couvrir une période complète.

## 📤 Argument de sortie

- S - Indice de lignes pour timetable.

## 📄 Description


<b>timerange</b> crée un indice de lignes pour les timetables. L'intervalle par défaut inclut la borne de début et exclut la borne de fin. 

Les bornes texte <b>'-inf'</b> et <b>'inf'</b> créent des intervalles non bornes d'un cote.

## 💡 Exemple



```matlab
TT = timetable(seconds((1:5)'), (10:10:50)', 'VariableNames', {'A'});
TT(timerange(seconds(2), seconds(4), 'closed'), :)
```


## 🔗 Voir aussi

[timetable](../../table/1_create_convert_tables/timetable.md), [withtol](../../table/8_timetables_events/withtol.md), [retime](../../table/8_timetables_events/retime.md), [synchronize](../../table/8_timetables_events/synchronize.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
