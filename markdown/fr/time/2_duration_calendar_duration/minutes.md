# minutes

Crée des durées depuis des minutes ou convertit des durées en minutes.

## 📝 Syntaxe

- d = minutes(x)
- x = minutes(d)

## 📥 Argument d'entrée

- inputs - Nombres de minutes numériques ou tableaux duration.

## 📤 Argument de sortie

- output - Un tableau duration pour une entrée numérique, ou des nombres de minutes double pour une entrée duration.

## 📄 Description


Crée des durées depuis des minutes ou convertit des durées en minutes. 

minutes stocke le temps écoule en secondes en interne et fournit une construction et extraction pratique en minutes. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

## 💡 Exemple

Utilisation de base.

```matlab
d = minutes([30 90])
seconds(d)
minutes(hours(2))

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
