#import "../nelson_help.typ": *

= extractevents <table:8_timetables_events.extractevents>

Extraire une table d'événements de lignes d'une timetable.

== Syntaxe

- #raw("ET = extractevents(TT, rows)");
- #raw("ET = extractevents(TT, labels)");
- #raw("ET = extractevents(..., Name, Value)");
- #raw("[ET, TT2] = extractevents(...)");

== Argument d'entrée

/ TT: Timetable d'entrée.
/ rows: Lignes de #strong[TT]; : numéros de lignes, masque logique, instants (datetime ou duration), timerange ou ':'.
/ labels: Vecteur categorical avec un élément par ligne de #strong[TT]; : les éléments définis sont les libellés des événements, les lignes a \<undefined\> ne sont pas des événements.
/ Name, Value: #strong[EventLabels];, #strong[EventLengths];, #strong[EventEnds]; : valeurs (scalaire ou une par événement) ; #strong[EventLabelsVariable];, #strong[EventLengthsVariable];, #strong[EventEndsVariable]; : variable de #strong[TT]; qui les contient ; #strong[EventDataVariables]; : variables de #strong[TT]; copiées dans la table d'événements ; #strong[PreserveEventVariables]; : true pour garder ces variables dans #strong[TT2]; (false par défaut).

== Argument de sortie

/ ET: Table d'événements : les instants des lignes sélectionnées et les variables d'événements.
/ TT2: Copie de #strong[TT]; sans les variables copiées dans #strong[ET];, sauf si #strong[PreserveEventVariables]; vaut true.

== Description

#strong[extractevents]; crée une table d'événements à partir de lignes d'une timetable. Seules les variables nommées par les options sont copiées : d'abord la variable des durées ou des fins d'événements, puis la variable des libellés, puis les variables de données, puis les variables créées à partir des valeurs #strong[EventLabels];, #strong[EventLengths]; et #strong[EventEnds];.

 Une variable d'événement ne peut pas aussi figurer dans #strong[EventDataVariables];. #strong[PreserveEventVariables]; nécessite au moins une option de variable et la deuxième sortie.

 Pour lire la table d'événements attachée à une timetable, utiliser #strong[TT.Properties.Events];.


== Exemples

``````matlab
TT = timetable(seconds([1; 2; 3; 4]), [10; 20; 30; 40], ["a"; "b"; "c"; "d"], 'VariableNames', {'A', 'L'});
ET = extractevents(TT, [2 4], 'EventLabelsVariable', 'L')
[ET, TT2] = extractevents(TT, timerange(seconds(2), seconds(4)), 'EventDataVariables', 'A')

``````

``````matlab
TT = timetable(seconds([1; 2; 3; 4]), [10; 20; 30; 40], 'VariableNames', {'A'});
ET = extractevents(TT, categorical(["start"; ""; ""; "stop"]))

``````


== Voir aussi

#nlink(<table:8_timetables_events.syncevents>)[syncevents];, #nlink(<table:8_timetables_events.eventtable>)[eventtable];, #nlink(<table:1_create_convert_tables.timetable>)[timetable];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
