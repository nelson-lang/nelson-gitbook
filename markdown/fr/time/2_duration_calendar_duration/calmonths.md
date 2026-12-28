# calmonths

Crée des durées calendaires contenant des mois calendaires.

## 📝 Syntaxe

- c = calmonths(x)
- c = calmonths(x, 'ArithmeticMethod', method)

## 📥 Argument d'entrée

- inputs - Nombres numériques de mois.

## 📤 Argument de sortie

- output - Un tableau calendarDuration avec composants mois.

## 📄 Description


Crée des durées calendaires contenant des mois calendaires. 

L arithmétique par mois gère les longueurs de mois variables et borne au dernier jour du mois destination si nécessaire. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion. 

<b>ArithmeticMethod</b> peut valoir 'default' ou 'endofmonth' (voir <b>calendarDuration</b>) : avec 'endofmonth', une fin de mois reste une fin de mois quand la durée calendaire est ajoutée à un datetime.

## 💡 Exemple

Utilisation de base.

```matlab
datetime(2024, 1, 31) + calmonths(1)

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
