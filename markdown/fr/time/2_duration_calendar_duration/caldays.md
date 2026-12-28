# caldays

Crée des durées calendaires contenant des jours entiers.

## 📝 Syntaxe

- c = caldays(x)

## 📥 Argument d'entrée

- inputs - Nombres numériques de jours.

## 📤 Argument de sortie

- output - Un tableau calendarDuration avec composants jours.

## 📄 Description


Crée des durées calendaires contenant des jours entiers. 

caldays stocke les valeurs dans le composant jours de calendarDuration. Pour des durées fixes de 24 heures écoulées, utilisez days. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

## 💡 Exemple

Utilisation de base.

```matlab
datetime(2024, 1, 1) + caldays(3)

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
