# lweekdate

Renvoie le dernier jour de semaine sélectionne dans un mois.

## 📝 Syntaxe

- d = lweekdate(weekdayNumber, yearNumber, monthNumber)

## 📥 Argument d'entrée

- inputs - Numéro de jour de semaine, année et mois.

## 📤 Argument de sortie

- output - Un numéro de date série.

## 📄 Description


Renvoie le dernier jour de semaine sélectionne dans un mois. 

Les numéros de jours suivent weekday. La fonction part de la fin du mois et recule jusqu au jour demandé. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

## 💡 Exemple

Utilisation de base.

```matlab
datestr(lweekdate(6, 2024, 5))

```


## 🔗 Voir aussi

[datetime](../../time/1_create_date_time_arrays/datetime.md), [duration](../../time/2_duration_calendar_duration/duration.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
