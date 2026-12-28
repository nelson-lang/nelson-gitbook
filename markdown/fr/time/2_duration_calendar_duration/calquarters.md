# calquarters

Crée des durées calendaires contenant des trimestres calendaires.

## 📝 Syntaxe

- c = calquarters(x)
- c = calquarters(x, 'ArithmeticMethod', method)

## 📥 Argument d'entrée

- inputs - Nombres numériques de trimestres.

## 📤 Argument de sortie

- output - Un tableau calendarDuration avec chaque trimestre stocke comme trois mois.

## 📄 Description


Crée des durées calendaires contenant des trimestres calendaires. 

Utilisez calquarters pour les décalages calendaires bases sur les mois. Cela diffère de days ou duration car la longueur des mois varie. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion. 

<b>ArithmeticMethod</b> peut valoir 'default' ou 'endofquarter' (voir <b>calendarDuration</b>) : avec 'endofquarter', une fin de trimestre reste une fin de trimestre quand la durée calendaire est ajoutée à un datetime.

## 💡 Exemple

Utilisation de base.

```matlab
datetime(2024, 1, 31) + calquarters(1)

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
