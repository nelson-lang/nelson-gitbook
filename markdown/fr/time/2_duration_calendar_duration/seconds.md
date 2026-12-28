# seconds

Crée des durées depuis des secondes ou extrait les secondes de durées.

## 📝 Syntaxe

- d = seconds(x)
- x = seconds(d)

## 📥 Argument d'entrée

- inputs - Nombres de secondes numériques ou tableaux duration.

## 📤 Argument de sortie

- output - Un tableau duration pour une entrée numérique, ou des nombres de secondes double pour une entrée duration.

## 📄 Description


Crée des durées depuis des secondes ou extrait les secondes de durées. 

seconds est l unité de base de temps écoule utilisée par duration. Elle est utile pour les comparaisons numériques, l arithmétique et la conversion depuis d autres unités. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

## 💡 Exemple

Utilisation de base.

```matlab
d = seconds([1 2])
seconds(minutes(2))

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
