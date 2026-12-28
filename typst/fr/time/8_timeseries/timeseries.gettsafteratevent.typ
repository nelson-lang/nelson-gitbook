#import "../nelson_help.typ": *

= timeseries.gettsafteratevent <time:8_timeseries.timeseries.gettsafteratevent>

Renvoie les échantillons au temps d'un événement ou après.

== Syntaxe

- #raw("tsOut = gettsafteratevent(ts, eventName)");

== Argument d'entrée

/ ts: Objet timeseries en entrée.
/ eventName: Nom d'un événement dans ts.Events.

== Argument de sortie

/ tsOut: Objet timeseries en sortie contenant les échantillons sélectionnés.

== Description

#strong[gettsafteratevent]; Recherche l'événement nommé et conserve les échantillons dont le temps est supérieur ou égal au temps de l'événement.


== Exemple

``````matlab
ts = timeseries([1; 2; 3], [10; 11; 12]);
ts = addevent(ts, tsdata.event('middle', 11));
gettsafteratevent(ts, 'middle').Data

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
