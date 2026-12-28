# between

Renvoie des durées calendaires entre deux valeurs datetime.

## 📝 Syntaxe

- c = between(t1, t2)
- c = between(t1, t2, components)
- c = between(t1, t2, components, 'ArithmeticMethod', method)

## 📥 Argument d'entrée

- inputs - Deux entrées datetime ou compatibles date et un sélecteur optionnel comme years, quarters, months ou days.

## 📤 Argument de sortie

- output - Un tableau calendarDuration.

## 📄 Description


Renvoie des durées calendaires entre deux valeurs datetime. 

components est un nom ou une cellule de noms parmi 'years', 'quarters', 'months', 'weeks', 'days' et 'time' (par défaut : years, months, days et time). Seuls ces composants sont utilisés, du plus grand au plus petit : chacun prend le plus grand nombre d'unités entières qui ne dépasse pas <b>t2</b>, le reste passe au suivant. Ainsi <b>t1 + c</b> vaut <b>t2</b> lorsque 'time' est demandé, sauf avec 'quarters' quand il reste des mois entiers : ces mois sont ajoutés puis retirés, ce qui peut déplacer un jour de fin de mois (le 31 janvier devient le 29 janvier en 2024), et les composants suivants partent de ce jour. Lorsque l'heure de <b>t2</b> est antérieure à celle de <b>t1</b>, le dernier jour n'est pas compté et la partie horaire contient les heures restantes. 

Le Format du résultat suit les composants : 'ymdt' par défaut, 'mdt' sans les années, avec 'q' pour les trimestres et 'w' pour les semaines. La partie horaire de datetimes avec fuseau est le temps écoulé. Un NaT donne NaN. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion. 

<b>ArithmeticMethod</b> ('default', 'endofmonth' avec le seul composant 'months', 'endofquarter' avec le seul composant 'quarters') compte les mois ou trimestres en gardant les fins de mois ou de trimestre, et devient la méthode arithmétique du résultat (voir <b>calendarDuration</b>).

## 💡 Exemples

Utilisation de base.

```matlab
c = between(datetime(2024, 1, 15), datetime(2024, 3, 20))
split(c, 'months')
split(c, 'days')
between(datetime(2024, 1, 31, 12, 0, 0), datetime(2024, 4, 1, 6, 0, 0))
between(datetime(2024, 1, 31, 12, 0, 0), datetime(2024, 4, 1, 6, 0, 0), {'weeks', 'days'})

```
Trimestres : les mois restants sont retirés, donc un jour de départ en fin de mois peut changer.

```matlab
t1 = datetime(2024, 1, 31);
t2 = datetime(2024, 2, 29);
between(t1, t2, 'time')
between(t1, t2, {'quarters', 'time'})
between(t1, datetime(2024, 5, 30), {'quarters', 'months', 'time'})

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
