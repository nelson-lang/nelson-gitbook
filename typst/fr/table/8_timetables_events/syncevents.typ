#import "../nelson_help.typ": *

= syncevents <table:8_timetables_events.syncevents>

Ajouter et synchroniser les variables de la table d'événements attachée à une timetable.

== Syntaxe

- #raw("TT2 = syncevents(TT)");
- #raw("TT2 = syncevents(TT, defaultLabel)");
- #raw("TT2 = syncevents(..., 'EventDataVariables', vars)");

== Argument d'entrée

/ TT: Timetable d'entrée avec une table d'événements dans #strong[TT.Properties.Events];.
/ defaultLabel: Scalaire : libellé des lignes sans événement, converti dans le type des libellés d'événements.
/ vars: Variables de la table d'événements a copier : noms (tableau de string, vecteur de caractères, cellule de vecteurs de caractères), indices ou masque logique.

== Argument de sortie

/ TT2: Timetable avec les variables d'événements ajoutées.

== Description

#strong[syncevents]; copie les variables de la table d'événements attachée à #strong[TT]; dans la timetable. Chaque ligne de #strong[TT]; reçoit les valeurs des événements qui ont lieu a son instant : un événement sans durée ni fin correspond aux lignes a son instant, un événement avec une durée ou une fin correspond aux lignes dans \[instant, fin). Une ligne correspondant a plusieurs événements est répétée, une fois par événement, dans l'ordre de la table d'événements. Les autres lignes reçoivent des valeurs manquantes (NaN, NaT, \<missing\>, \<undefined\>, un vecteur de caractères vide dans une cellule, 0 ou false).

 Par défaut, toutes les variables de la table d'événements sont copiées sauf la variable des durées ou des fins d'événements. Avec #strong[EventDataVariables];, seules les variables listées sont copiées, dans cet ordre.

 Une variable copiée dont le nom est déjà une variable de #strong[TT]; est ajoutée avec le suffixe #strong[\_et];, la variable de #strong[TT]; étant renommée avec le suffixe #strong[\_tt];. Les unités et descriptions des variables d'événements sont copiées. La table d'événements reste attachée au résultat.

 Une erreur est levée quand aucune table d'événements n'est attachée à #strong[TT];. Pour attacher des événements, affecter #strong[TT.Properties.Events];.


== Exemples

``````matlab
TT = timetable(seconds([1; 2; 3; 4]), [10; 20; 30; 40], 'VariableNames', {'A'});
TT.Properties.Events = eventtable(seconds([2; 4]), 'EventLabels', ["start"; "stop"]);
syncevents(TT)
syncevents(TT, "none")

``````

``````matlab
TT = timetable(seconds((1:5)'), (1:5)', 'VariableNames', {'A'});
E = timetable(seconds(1.5), "heat", seconds(2), 80, 'VariableNames', {'L', 'D', 'Power'});
TT.Properties.Events = eventtable(E, 'EventLabelsVariable', 'L', 'EventLengthsVariable', 'D');
syncevents(TT, 'EventDataVariables', "Power")

``````


== Voir aussi

#nlink(<table:8_timetables_events.extractevents>)[extractevents];, #nlink(<table:8_timetables_events.eventtable>)[eventtable];, #nlink(<table:1_create_convert_tables.timetable>)[timetable];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
