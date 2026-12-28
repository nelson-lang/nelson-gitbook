#import "nelson_help.typ": *

= notify <handle:notify>

Notifie les écouteurs d'un événement classdef.

== Syntaxe

- #raw("notify(obj, eventName)");
- #raw("notify(obj, eventName, eventData)");

== Argument d'entrée

/ obj: un objet handle classdef
/ eventName: un nom d'événement sous forme de chaîne
/ eventData: données d'événement optionnelles transmises aux callbacks

== Description

#strong[notify]; exécute les callbacks enregistrés pour un événement d'objet handle classdef.

 Les callbacks reçoivent l'objet source et les données d'événement fournies.


== Exemple

Notifier les écouteurs d'un événement.

``````matlab
d = [tempdir(), 'nelson_help_notify/'];
mkdir(d);
filewrite([d, '/NelsonHelpNotifyCounter.m'], ["classdef NelsonHelpNotifyCounter < handle"; "  events"; "    CountChanged"; "  end"; "end"]);
addpath(d);
counter = NelsonHelpNotifyCounter();
lh = addlistener(counter, 'CountChanged', @(src, eventData) disp('changed'));
notify(counter, 'CountChanged');
delete(lh);
delete(counter)
``````


== Voir aussi

#nlink(<handle:addlistener>)[addlistener];, #nlink(<handle:events>)[events];, #nlink(<interpreter:classdef>)[classdef];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [support de notification d'événements classdef ajouté],
)

// Auteur: Allan CORNET
