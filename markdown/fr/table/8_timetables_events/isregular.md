# isregular

Déterminer si les temps de lignes sont régulièrement espaces.

## 📝 Syntaxe

- tf = isregular(TT)

## 📥 Argument d'entrée

- TT - Timetable d'entrée.

## 📤 Argument de sortie

- tf - Scalaire logique.

## 📄 Description


<b>isregular</b> renvoie vrai quand toutes les différences entre temps adjacents sont égales. 

L'unité peut aussi être 'endofmonth' (chaque date en fin de mois, à un nombre constant de mois d'écart) ou 'endofquarter' (chaque date en fin de trimestre, à un nombre constant de trimestres d'écart).

## 💡 Exemple


```matlab
TT = timetable(seconds([1; 2; 3]), [10; 20; 30], 'VariableNames', {'A'});
isregular(TT)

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
