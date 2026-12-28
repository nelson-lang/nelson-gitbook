#import "../nelson_help.typ": *

= timeseries.getsampleusingtime <time:8_timeseries.timeseries.getsampleusingtime>

Renvoie les échantillons sélectionnés par temps.

== Syntaxe

- #raw("tsOut = getsampleusingtime(ts, t)");
- #raw("tsOut = getsampleusingtime(ts, t1, t2)");

== Argument d'entrée

/ ts: Objet timeseries en entrée.
/ t: Temps exact de l'échantillon.
/ t1: Temps de début.
/ t2: Temps de fin.

== Argument de sortie

/ tsOut: Timeseries avec les échantillons sélectionnés.

== Description

#strong[getsampleusingtime]; Sélectionne des échantillons a des temps exacts ou dans un intervalle temporel fermé.


== Exemple

``````matlab
ts = timeseries([10; 20; 30], [1; 2; 3]);
ts2 = getsampleusingtime(ts, 2, 3);
ts2.Data

``````


== Voir aussi

#nlink(<time:8_timeseries.timeseries>)[timeseries];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
