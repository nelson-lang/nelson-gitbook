# extractevents

Extraire une table d'événements de lignes d'une timetable.

## 📝 Syntaxe

- ET = extractevents(TT, rows)
- ET = extractevents(TT, labels)
- ET = extractevents(..., Name, Value)
- [ET, TT2] = extractevents(...)

## 📥 Argument d'entrée

- TT - Timetable d'entrée.
- rows - Lignes de <b>TT</b> : numéros de lignes, masque logique, instants (datetime ou duration), timerange ou ':'.
- labels - Vecteur categorical avec un élément par ligne de <b>TT</b> : les éléments définis sont les libellés des événements, les lignes a <undefined> ne sont pas des événements.
- Name, Value - <b>EventLabels</b>, <b>EventLengths</b>, <b>EventEnds</b> : valeurs (scalaire ou une par événement) ; <b>EventLabelsVariable</b>, <b>EventLengthsVariable</b>, <b>EventEndsVariable</b> : variable de <b>TT</b> qui les contient ; <b>EventDataVariables</b> : variables de <b>TT</b> copiées dans la table d'événements ; <b>PreserveEventVariables</b> : true pour garder ces variables dans <b>TT2</b> (false par défaut).

## 📤 Argument de sortie

- ET - Table d'événements : les instants des lignes sélectionnées et les variables d'événements.
- TT2 - Copie de <b>TT</b> sans les variables copiées dans <b>ET</b>, sauf si <b>PreserveEventVariables</b> vaut true.

## 📄 Description


<b>extractevents</b> crée une table d'événements à partir de lignes d'une timetable. Seules les variables nommées par les options sont copiées : d'abord la variable des durées ou des fins d'événements, puis la variable des libellés, puis les variables de données, puis les variables créées à partir des valeurs <b>EventLabels</b>, <b>EventLengths</b> et <b>EventEnds</b>. 

Une variable d'événement ne peut pas aussi figurer dans <b>EventDataVariables</b>. <b>PreserveEventVariables</b> nécessite au moins une option de variable et la deuxième sortie. 

Pour lire la table d'événements attachée à une timetable, utiliser <b>TT.Properties.Events</b>.

## 💡 Exemples


```matlab
TT = timetable(seconds([1; 2; 3; 4]), [10; 20; 30; 40], ["a"; "b"; "c"; "d"], 'VariableNames', {'A', 'L'});
ET = extractevents(TT, [2 4], 'EventLabelsVariable', 'L')
[ET, TT2] = extractevents(TT, timerange(seconds(2), seconds(4)), 'EventDataVariables', 'A')

```

```matlab
TT = timetable(seconds([1; 2; 3; 4]), [10; 20; 30; 40], 'VariableNames', {'A'});
ET = extractevents(TT, categorical(["start"; ""; ""; "stop"]))

```


## 🔗 Voir aussi

[syncevents](../../table/8_timetables_events/syncevents.md), [eventtable](../../table/8_timetables_events/eventtable.md), [timetable](../../table/1_create_convert_tables/timetable.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
