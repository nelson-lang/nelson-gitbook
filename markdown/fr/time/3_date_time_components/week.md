# week

Calcule les numéros de semaine dans l année calendaire.

## 📝 Syntaxe

- w = week(t)

## 📥 Argument d'entrée

- inputs - Valeurs datetime, numéros de date série ou entrées compatibles date.

## 📤 Argument de sortie

- output - Un tableau double de numéros de semaine commençant a 1.

## 📄 Description


Calcule les numéros de semaine dans l année calendaire. 

L implémentation compte des blocs de sept jours depuis le 1 janvier de chaque année. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

## 💡 Exemple

Utilisation de base.

```matlab
week(datetime(2024, 1, 1))
week(datetime(2024, 1, 8))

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
