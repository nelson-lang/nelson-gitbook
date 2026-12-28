#import "../nelson_help.typ": *

= duration <time:2_duration_calendar_duration.duration>

Crée des durées de temps écoule.

== Syntaxe

- #raw("d = duration(h, m, s)");
- #raw("d = duration(h, m, s, ms)");
- #raw("d = duration(text)");
- #raw("d = duration(text, 'InputFormat', fmt)");
- #raw("d = duration(x)");

== Argument d'entrée

/ inputs: Heures, minutes, secondes, millisecondes optionnelles, texte de durée ou matrice numérique N par 3.

== Argument de sortie

/ output: Un tableau duration contenant des secondes écoulées et un format d affichage.

== Description

Crée des durées de temps écoule.

 Le constructeur accepte des composants numériques et des textes séparés par deux-points. Utilisez hours, minutes, seconds, milliseconds, days et years pour construire ou convertir par unité.

 #strong[string]; renvoie le texte affiche de chaque élément et #strong[\<missing\>]; pour une durée #strong[NaN]; ; l'affichage, #strong[char]; et #strong[cellstr]; conservent le texte NaN (#strong[cellstr(d, fmt)]; utilise le format #strong[fmt];). #strong[duration(missing)];, et l'affectation de #strong[missing]; dans un tableau duration, donnent #strong[NaN];.

 #strong[duration.empty(m, n, ...)]; renvoie un tableau duration vide. Une comparaison avec #strong[missing]; est fausse (#strong[\~\=]; est vraie), comme avec une durée #strong[NaN];.

 Un texte vide ou manquant donne #strong[NaN]; : #strong[d(2) \= '']; remplace l'élément par #strong[NaN];, et #strong[d(2) \= \[\]]; le supprime. Les textes #strong[NaN];, #strong[Inf]; et #strong[-Inf]; sont acceptés.

 Un texte est converti par les comparaisons (#strong[d \=\= '00:00:02'];) et par #strong[isequal];, #strong[min];, #strong[max];, #strong[mod];, #strong[rem];, #strong[ismember]; et les fonctions d'ensembles. Dans un tableau de textes, un texte invalide donne #strong[NaN]; quand au moins un autre texte est valide. Une valeur #strong[double]; est un nombre de jours. Le pas par défaut de #strong[d1:d2]; est d'un jour.

 Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.


== Exemple

Utilisation de base.

``````matlab
d = duration(1, 2, 3)
seconds(d)
duration('1:02', 'InputFormat', 'mm:ss')
string(seconds([1 NaN]))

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
