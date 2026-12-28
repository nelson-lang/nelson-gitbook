# m2xdate

Convertit des dates série Nelson en numéros de date série tableur.

## 📝 Syntaxe

- x = m2xdate(t)

## 📥 Argument d'entrée

- inputs - Valeurs datetime, numéros de date série ou entrées compatibles date.

## 📤 Argument de sortie

- output - Un tableau double de numéros de date série tableur.

## 📄 Description


Convertit des dates série Nelson en numéros de date série tableur. 

m2xdate soustrait l origine tableur 1899-12-30 aux numéros de date série Nelson. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

## 💡 Exemple

Utilisation de base.

```matlab
m2xdate(datetime(1900, 1, 1))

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
