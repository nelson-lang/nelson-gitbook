# eventtable

Créer une table d'événements pour un timetable.

## 📝 Syntaxe

- E = eventtable(eventTimes)
- E = eventtable(TT)
- E = eventtable(\_\_\_, 'EventLabels', labels)
- E = eventtable(\_\_\_, 'EventLengths', lengths)
- E = eventtable(\_\_\_, 'EventEnds', ends)
- E = eventtable(\_\_\_, 'EventLabelsVariable', name)
- E = eventtable(\_\_\_, 'EventLengthsVariable', name)
- E = eventtable(\_\_\_, 'EventEndsVariable', name)

## 📥 Argument d'entrée

- eventTimes - Vecteur datetime ou duration contenant les temps de début des événements.
- TT - Timetable dont les temps de lignes deviennent les temps d'événements et dont les variables deviennent les variables d'événements.
- labels - Étiquettes d'événements. Une valeur scalaire est étendue à tous les événements.
- lengths - Valeurs duration qui indiquent les durées d'événements.
- ends - Valeurs datetime ou duration qui indiquent les fins d'événements.
- name - Nom ou indice d'une variable du timetable d'entrée contenant les étiquettes, durées ou fins d'événements. Valide seulement si la première entrée est un timetable.

## 📤 Argument de sortie

- E - Eventtable : un timetable dont les temps de lignes sont les temps d'événements.

## 📄 Description


<b>eventtable</b> crée une eventtable qui peut être attachée à un timetable avec <b>Properties.Events</b> ; <b>syncevents</b> copie ensuite ses variables dans le timetable. 

Quand l'entrée est un vecteur de temps, les étiquettes, durées et fins d'événements sont indiquées par des arguments nom-valeur. Les variables supplémentaires sont fournies en créant d'abord un timetable puis en le passant a <b>eventtable</b> : toute entrée positionnelle après la première est une erreur. 

Une eventtable est un timetable : les temps d'événements sont ses temps de lignes (<b>E.Properties.RowTimes</b>, ou <b>E.Time</b>) et non une variable ; <b>size</b>, <b>width</b>, l'indexation et la concaténation se comportent comme pour un timetable. 

<b>E.Properties</b> commence par <b>EventLabelsVariable</b>, <b>EventLengthsVariable</b> et <b>EventEndsVariable</b>, les noms des variables contenant les étiquettes, durées et fins d'événements ([] si non définies). On peut leur affecter un nom ou un indice de variable, ou []. Une variable renommée ou supprimée n'est plus utilisée. 

Créée à partir de temps d'événements sans étiquettes, l'eventtable reçoit les étiquettes "Event 1", "Event 2", ... dans une variable <b>EventLabels</b>. Créée à partir d'un timetable, aucune variable ne sert d'étiquettes sauf indication contraire.

## 💡 Exemples


```matlab
eventTimes = datetime(2022, 11, [3; 5; 10; 14]);
eventType = {'Hail'; 'Rain'; 'Snow'; 'Rain'};
eventLength = hours([1.2; 36; 18; 20]);
E = eventtable(eventTimes, ...
  'EventLabels', eventType, ...
  'EventLengths', eventLength)

```

```matlab
t = datetime(2022, 11, (1:15)');
temperature = [36; 31; 37; 36; 38; 32; 35; 34; 32; 30; 39; 34; 31; 40; 34];
humidity = [45; 76; 43; 46; 72; 54; 50; 45; 72; 58; 54; 58; 73; 78; 66];
TT = timetable(t, temperature, humidity, 'VariableNames', {'Temperature', 'Humidity'});
eventTimes = t([3; 5; 10; 14]);
eventType = {'Hail'; 'Rain'; 'Snow'; 'Rain'};
eventLength = hours([1.2; 36; 18; 20]);
precipitation = [12.7; 114.3; 25.4; 177.8];
eventData = timetable(eventTimes, eventType, eventLength, precipitation, ...
  'VariableNames', {'EventType', 'EventLength', 'Precipitation'});
E = eventtable(eventData, ...
  'EventLabelsVariable', 'EventType', ...
  'EventLengthsVariable', 'EventLength');
TT.Properties.Events = E;
stackedplot(TT)

```


## 🔗 Voir aussi

[timetable](../../table/1_create_convert_tables/timetable.md), [syncevents](../../table/8_timetables_events/syncevents.md), [extractevents](../../table/8_timetables_events/extractevents.md), [stackedplot](../../graphics/1_plots/4_data_distribution_plots/stackedplot.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
