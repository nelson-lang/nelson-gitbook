#import "nelson_help.typ": *

= addlistener <handle:addlistener>

Ajoute un callback écouteur a un événement classdef.

== Syntaxe

- #raw("lh = addlistener(obj, eventName, callback)");
- #raw("lh = addlistener(obj, propertyName, propertyEvent, callback)");

== Argument d'entrée

/ obj: un objet handle classdef
/ eventName: un nom d'événement sous forme de chaîne
/ propertyName: un nom de propriété GetObservable ou SetObservable sous forme de chaîne
/ propertyEvent: PreGet, PostGet, PreSet ou PostSet
/ callback: un handle de fonction appelé avec les arguments source et données d'événement

== Argument de sortie

/ lh: un handle event.listener

== Description

#strong[addlistener]; enregistre un callback pour un événement d'objet handle classdef.

 Pour les propriétés observables, utilisez #strong[PreGet];, #strong[PostGet];, #strong[PreSet]; ou #strong[PostSet];. Les données d'événement de propriété contiennent #strong[EventName];, #strong[PropertyName]; et #strong[AffectedObject];.

 Supprimez le handle écouteur retourné pour le détacher de l'objet source.


== Exemples

Attacher un callback a un événement.

``````matlab
d = [tempdir(), 'nelson_help_addlistener/'];
mkdir(d);
filewrite([d, '/NelsonHelpAddListenerCounter.m'], ["classdef NelsonHelpAddListenerCounter < handle"; "  events"; "    CountChanged"; "  end"; "  methods"; "    function trigger(obj)"; "      notify(obj, 'CountChanged');"; "    end"; "  end"; "end"]);
addpath(d);
counter = NelsonHelpAddListenerCounter();
lh = addlistener(counter, 'CountChanged', @(src, eventData) disp('changed'));
counter.trigger();
delete(lh);
delete(counter)
``````

Attacher un callback a une propriété observable.

``````matlab
d = [tempdir(), 'nelson_help_addlistener_property/'];
if ~isdir(d)
  mkdir(d);
end
filewrite([d, '/NelsonHelpObservableCounter.m'], ["classdef NelsonHelpObservableCounter < handle"; "  properties (SetObservable)"; "    Count = 0"; "  end"; "  properties"; "    LastEvent = ''"; "  end"; "  methods"; "    function record(obj, eventData)"; "      obj.LastEvent = eventData.EventName;"; "    end"; "  end"; "end"]);
addpath(d);
counter = NelsonHelpObservableCounter();
lh = addlistener(counter, 'Count', 'PostSet', @(src, eventData) src.record(eventData));
counter.Count = 2;
counter.LastEvent
delete(lh);
delete(counter)
``````


== Voir aussi

#nlink(<handle:listener>)[listener];, #nlink(<handle:notify>)[notify];, #nlink(<handle:events>)[events];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [support des écouteurs classdef ajouté],
)

// Auteur: Allan CORNET
