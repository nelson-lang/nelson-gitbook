# exceltime

Convertit des valeurs datetime en numéros de date série tableur.

## 📝 Syntaxe

- e = exceltime(t)

## 📥 Argument d'entrée

- inputs - Un tableau datetime.

## 📤 Argument de sortie

- output - Un tableau double de numéros de date série tableur.

## 📄 Description


Convertit des valeurs datetime en numéros de date série tableur. 

exceltime utilise l origine 1899-12-30 employée par les calculs courants de dates série de tableur. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

## 💡 Exemple

Utilisation de base.

```matlab
exceltime(datetime(1899, 12, 31))
exceltime(datetime(1900, 1, 1))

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
