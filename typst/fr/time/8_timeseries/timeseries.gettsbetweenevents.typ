#import "../nelson_help.typ": *

= timeseries.gettsbetweenevents <time:8_timeseries.timeseries.gettsbetweenevents>

Renvoie les échantillons entre deux événements.

== Syntaxe

- #raw("tsOut = gettsbetweenevents(ts, firstEvent, secondEvent)");

== Argument d'entrée

/ ts: Objet timeseries en entrée.
/ firstEvent: Nom du premier événement.
/ secondEvent: Nom du second événement.

== Argument de sortie

/ tsOut: Objet timeseries en sortie contenant les échantillons sélectionnés.

== Description

#strong[gettsbetweenevents]; Conserve les échantillons dont le temps est compris entre les temps des événements nommés, bornes incluses.


== Exemple

``````matlab
ts = timeseries([1; 2; 3], [10; 11; 12]);
ts = addevent(ts, tsdata.event('start', 10));
ts = addevent(ts, tsdata.event('stop', 11));
gettsbetweenevents(ts, 'start', 'stop').Data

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
