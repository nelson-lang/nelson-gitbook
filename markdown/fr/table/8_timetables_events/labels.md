# labels

Indice de ligne de timetable par valeurs de temps de ligne.

## 📝 Syntaxe

- S = labels(lbls)

## 📥 Argument d'entrée

- lbls - tableau datetime, duration, double ou single : valeurs de temps de ligne à sélectionner.

## 📤 Argument de sortie

- S - indice de ligne de timetable.

## 📄 Description


<b>labels</b> distingue les valeurs de temps de ligne des positions de ligne quand un timetable a des temps de ligne numériques : <b>TT(labels(3), :)</b> sélectionne les lignes dont le temps vaut 3, alors que <b>TT(3, :)</b> est la troisième ligne. Toutes les lignes à une valeur de label sont sélectionnées, label par label. Dans une affectation, un label qui n'est pas un temps de ligne ajoute une ligne. Des labels datetime ou duration sélectionnent comme des indices datetime ou duration.

## 💡 Exemple

Lignes par valeur ou par position.

```matlab
TT = timetable([37.3; 39.1; 42.3], 'RowTimes', [1; 3; 236], 'VariableNames', {'Temp'})
TT(labels(3), :)
TT(3, :)

```


## 🔗 Voir aussi

[timetable](../../table/1_create_convert_tables/timetable.md), [withtol](../../table/8_timetables_events/withtol.md), [timerange](../../table/8_timetables_events/timerange.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
