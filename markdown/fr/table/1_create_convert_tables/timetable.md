# timetable

Créer une timetable à partir de variables et de temps de lignes.

## 📝 Syntaxe

- TT = timetable(rowTimes, var1, ..., varN)
- TT = timetable(var1, ..., varN, 'RowTimes', rowTimes)
- TT = timetable('Size', sz, 'VariableTypes', types)

## 📥 Argument d'entrée

- rowTimes - Vecteur datetime ou duration utilisé comme temps de lignes.
- var1, ..., varN - Variables avec une ligne par temps de ligne.

## 📤 Argument de sortie

- TT - Objet timetable.

## 📄 Description


<b>timetable</b> crée une timetable, un objet tabulaire dont les lignes sont identifiées par des temps. 

Les temps de lignes peuvent être fournis comme premier argument ou avec l'argument nom-valeur <b>'RowTimes'</b>. 

Les noms de variables, noms de dimensions, description, données utilisateur et propriétés personnalisées sont stockés dans <b>TT.Properties</b>. 

Les temps de ligne peuvent aussi être des nombres réels <b>double</b> ou <b>single</b> (distance, profondeur, ...), donnés par l'argument nom-valeur <b>RowTimes</b>, ou produits par un <b>StartTime</b> ou un <b>TimeStep</b> numérique (<b>timetable(x, 'SampleRate', 100, 'StartTime', 1)</b> donne 1, 1.01, 1.02, ...). Un indice numérique reste une position de ligne : utilisez <b>labels</b> pour sélectionner les lignes par leurs temps de ligne numériques (<b>TT(labels(3), :)</b>). Le premier argument positionnel doit rester un vecteur datetime ou duration.

## 💡 Exemple



```matlab
t = datetime(2024, 1, 1) + days(0:2)';
TT = timetable(t, [10; 20; 30], 'VariableNames', {'A'});
TT.Properties.RowTimes
```


## 🔗 Voir aussi

[table](../../table/1_create_convert_tables/table.md), [array2timetable](../../table/1_create_convert_tables/array2timetable.md), [table2timetable](../../table/1_create_convert_tables/table2timetable.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
