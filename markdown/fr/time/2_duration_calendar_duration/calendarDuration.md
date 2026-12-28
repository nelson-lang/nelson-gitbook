# calendarDuration

Crée des durées calendaires avec composants mois, jours et temps.

## 📝 Syntaxe

- c = calendarDuration(y, mo, d)
- c = calendarDuration(y, mo, d, h, mi, s)
- c = calendarDuration(x)
- c = calendarDuration(..., 'Format', fmt)
- c = calendarDuration(..., 'ArithmeticMethod', method)

## 📥 Argument d'entrée

- inputs - Années calendaires, mois, jours et composants horaires optionnels, ou tableaux numériques.
- fmt - Format d'affichage : vecteur de caractères ou chaîne scalaire composé des lettres 'yqmwdt' dans cet ordre (par défaut 'ymdt').

## 📤 Argument de sortie

- output - Un tableau calendarDuration contenant mois, jours, secondes et format d affichage.

## 📄 Description


Crée des durées calendaires avec composants mois, jours et temps. 

Les durées calendaires conservent la sémantique calendrier lors des additions avec datetime. Les calculs par mois bornent les jours à la fin du mois si nécessaire. 

La propriété <b>Format</b> choisit les unités affichées : 'y' années, 'q' trimestres, 'm' mois, 'w' semaines, 'd' jours, 't' temps. Elle doit contenir 'm', 'd' et 't' ; un format sans ces lettres est complété avec un avertissement (par exemple 'ymd' devient 'ymdt'). Le format par défaut est 'ymdt', <b>calweeks</b> renvoie 'ymwdt' et <b>calquarters</b> renvoie 'qmdt'. 

La concaténation et l'addition de durées calendaires utilisent toutes les unités présentes dans les formats des opérandes. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion. 

<b>ArithmeticMethod</b> (fixée à la création, en lecture seule) indique comment des mois s'ajoutent à un datetime : 'default' garde le jour du mois (limité à la fin du mois), 'endofmonth' garde une fin de mois en fin de mois et 'endofquarter' une fin de trimestre en fin de trimestre (30-Sep-2000 + 1 mois donne 31-Oct-2000 avec 'endofmonth'). Ces deux méthodes exigent des mois entiers (multiples de 3 pour 'endofquarter') sans jours ni temps, fixent le format à 'mdt' ou 'qmdt' et sont indiquées dans l'en-tête d'affichage. Les opérations gardent la méthode de leurs opérandes si elle est commune, sinon 'default'.

## 💡 Exemples

Utilisation de base.

```matlab
c = calendarDuration(0, 1, 3)
t = datetime(2024, 1, 31) + c

```
Format d'affichage.

```matlab
c = calendarDuration(1, 5, 10, 'Format', 'yqmwdt')
c.Format
c.Format = 'mdt'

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
