# timeseries2timetable

Convertir des données de série temporelle en timetable.

## 📝 Syntaxe

- TT = timeseries2timetable(ts)
- TT = timeseries2timetable(ts1, ..., tsN)
- TT = timeseries2timetable(tsArray)

## 📥 Argument d'entrée

- ts - Données de série temporelle.
- ts1, ..., tsN - Séries temporelles partageant le même vecteur de temps, les mêmes TimeInfo Units et TimeInfo StartDate.
- tsArray - Tableau non vide de séries temporelles, converti dans l'ordre des colonnes. Il doit être la seule entrée.

## 📤 Argument de sortie

- TT - Objet timetable.

## 📄 Description


<b>timeseries2timetable</b> convertit un objet timeseries en timetable. 

Les temps numériques relatifs deviennent des durées. Les métadonnées de temps absolu deviennent des temps datetime. 

Chaque série temporelle devient une variable, nommée d'après la propriété <b>Name</b> de la série, ou <b>Data</b> si elle est vide. Les noms en double sont rendus uniques. Pour combiner des séries ayant des vecteurs de temps différents, convertissez-les séparément puis utilisez <b>synchronize</b>.

## 💡 Exemple


```matlab
ts = timeseries([1; 2; 3], [0; 1; 2], 'Name', 'speed');
TT = timeseries2timetable(ts)

```


## 🔗 Voir aussi

[timetable](../../table/1_create_convert_tables/timetable.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
