# posixtime

Convertit des valeurs datetime en secondes écoulées depuis l époque POSIX.

## 📝 Syntaxe

- p = posixtime(t)

## 📥 Argument d'entrée

- inputs - Un tableau datetime.

## 📤 Argument de sortie

- output - Un tableau double de secondes écoulées depuis 1970-01-01 00:00:00.

## 📄 Description


Convertit des valeurs datetime en secondes écoulées depuis l époque POSIX. 

posixtime est utile pour échanger avec des systèmes qui représentent les temps comme secondes depuis l époque Unix. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

## 💡 Exemple

Utilisation de base.

```matlab
posixtime(datetime(1970, 1, 1))
posixtime(datetime(1970, 1, 2))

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
