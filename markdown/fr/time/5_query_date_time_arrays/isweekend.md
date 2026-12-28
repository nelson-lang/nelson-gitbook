# isweekend

Teste si des dates tombent un samedi ou un dimanche.

## 📝 Syntaxe

- tf = isweekend(t)

## 📥 Argument d'entrée

- inputs - Valeurs datetime, numéros de date série ou entrées compatibles date.

## 📤 Argument de sortie

- output - Un tableau logique.

## 📄 Description


Teste si des dates tombent un samedi ou un dimanche. 

isweekend utilise la numérotation weekday ou dimanche et samedi sont des jours de weekend. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

## 💡 Exemple

Utilisation de base.

```matlab
isweekend(datetime(2024, 6, 8))
isweekend(datetime(2024, 6, 10))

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
