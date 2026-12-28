# hms

Sépare les valeurs datetime ou duration en heures, minutes et secondes.

## 📝 Syntaxe

- [h, m, s] = hms(t)

## 📥 Argument d'entrée

- inputs - Entrée datetime, duration, numéro de date série ou compatible date.

## 📤 Argument de sortie

- output - Trois tableaux double contenant heures, minutes et secondes.

## 📄 Description


Sépare les valeurs datetime ou duration en heures, minutes et secondes. 

Pour une entrée duration, la partie heures peut dépasser 23 car elle représente des heures écoulées. Pour datetime, elle représente l heure du jour. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

## 💡 Exemple

Utilisation de base.

```matlab
[h, m, s] = hms(duration(27, 5, 6))
[h, m, s] = hms(datetime(2024, 5, 17, 13, 14, 15))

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
