# days

Crée des durées depuis des jours ou convertit des durées en jours.

## 📝 Syntaxe

- d = days(x)
- x = days(d)

## 📥 Argument d'entrée

- inputs - Nombres de jours numériques ou tableaux duration.

## 📤 Argument de sortie

- output - Un tableau duration pour une entrée numérique, ou des nombres de jours double pour une entrée duration.

## 📄 Description


Crée des durées depuis des jours ou convertit des durées en jours. 

days représente des périodes écoulées de 24 heures. Pour une arithmétique calendaire en calendarDuration, utilisez caldays. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

## 💡 Exemple

Utilisation de base.

```matlab
d = days([1 2])
seconds(d)
days(hours(48))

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
