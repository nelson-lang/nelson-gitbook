#import "../nelson_help.typ": *

= between <time:4_date_arithmetic_ranges.between>

Renvoie des durées calendaires entre deux valeurs datetime.

== Syntaxe

- #raw("c = between(t1, t2)");
- #raw("c = between(t1, t2, components)");
- #raw("c = between(t1, t2, components, 'ArithmeticMethod', method)");

== Argument d'entrée

/ inputs: Deux entrées datetime ou compatibles date et un sélecteur optionnel comme years, quarters, months ou days.

== Argument de sortie

/ output: Un tableau calendarDuration.

== Description

Renvoie des durées calendaires entre deux valeurs datetime.

 components est un nom ou une cellule de noms parmi 'years', 'quarters', 'months', 'weeks', 'days' et 'time' (par défaut : years, months, days et time). Seuls ces composants sont utilisés, du plus grand au plus petit : chacun prend le plus grand nombre d'unités entières qui ne dépasse pas #strong[t2];, le reste passe au suivant. Ainsi #strong[t1 + c]; vaut #strong[t2]; lorsque 'time' est demandé, sauf avec 'quarters' quand il reste des mois entiers : ces mois sont ajoutés puis retirés, ce qui peut déplacer un jour de fin de mois (le 31 janvier devient le 29 janvier en 2024), et les composants suivants partent de ce jour. Lorsque l'heure de #strong[t2]; est antérieure à celle de #strong[t1];, le dernier jour n'est pas compté et la partie horaire contient les heures restantes.

 Le Format du résultat suit les composants : 'ymdt' par défaut, 'mdt' sans les années, avec 'q' pour les trimestres et 'w' pour les semaines. La partie horaire de datetimes avec fuseau est le temps écoulé. Un NaT donne NaN.

 Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

 #strong[ArithmeticMethod]; ('default', 'endofmonth' avec le seul composant 'months', 'endofquarter' avec le seul composant 'quarters') compte les mois ou trimestres en gardant les fins de mois ou de trimestre, et devient la méthode arithmétique du résultat (voir #strong[calendarDuration];).


== Exemples

Utilisation de base.

``````matlab
c = between(datetime(2024, 1, 15), datetime(2024, 3, 20))
split(c, 'months')
split(c, 'days')
between(datetime(2024, 1, 31, 12, 0, 0), datetime(2024, 4, 1, 6, 0, 0))
between(datetime(2024, 1, 31, 12, 0, 0), datetime(2024, 4, 1, 6, 0, 0), {'weeks', 'days'})

``````

Trimestres : les mois restants sont retirés, donc un jour de départ en fin de mois peut changer.

``````matlab
t1 = datetime(2024, 1, 31);
t2 = datetime(2024, 2, 29);
between(t1, t2, 'time')
between(t1, t2, {'quarters', 'time'})
between(t1, datetime(2024, 5, 30), {'quarters', 'months', 'time'})

``````


== Voir aussi

#nlink(<time:1_create_date_time_arrays.datetime>)[datetime];, #nlink(<time:2_duration_calendar_duration.duration>)[duration];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
