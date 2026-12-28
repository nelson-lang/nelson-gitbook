#import "../nelson_help.typ": *

= timerfindall <time:7_timers.timerfindall>

Trouver tous les objets timer qui correspondent à des critères de propriétés, y compris les timers caches.

== Syntaxe

- #raw("out = timerfindall()");
- #raw("out = timerfindall('PropertyName', PropertyValue, ...)");
- #raw("out = timerfindall(t, 'PropertyName', PropertyValue, ...)");
- #raw("out = timerfindall(values)");

== Argument d'entrée

/ t: Tableau d'objets timer utilisé comme source de recherche.
/ PropertyName, PropertyValue: Critères de propriétés. Les timers retournés doivent correspondre à toutes les valeurs demandées.
/ values: Structure scalaire dont les champs contiennent les critères de propriétés.

== Argument de sortie

/ out: Tableau d'objets timer correspondants, y compris les objets dont la propriété #strong[ObjectVisibility]; vaut #strong[off];.

== Description

#strong[timerfindall]; retourne les objets timer qui correspondent à tous les critères de propriétés spécifiés. Contrairement a #strong[timerfind];, elle inclut les timers caches.

 Elle peut aussi retourner les objets timer dont la variable d'origine est sortie de portée, jusqu'a leur suppression.


== Exemples

Trouver un timer cache par tag.

``````matlab
t = timer('ObjectVisibility', 'off', ...
  'Tag', 'demo-hidden', ...
  'TimerFcn', @(src, event) disp('hidden'));
visibleOnly = timerfind('Tag', 'demo-hidden')
includingHidden = timerfindall('Tag', 'demo-hidden')
delete(t);
``````

Utiliser une structure de critères.

``````matlab
t = timer('Name', 'criteriaTimer', ...
  'Tag', 'criteria', ...
  'TimerFcn', @(src, event) disp('criteria'));
criteria = struct('Name', 'criteriaTimer', 'Tag', 'criteria');
found = timerfindall(criteria)
delete(t);
``````


== Voir aussi

#nlink(<time:7_timers.timer>)[timer];, #nlink(<time:7_timers.timerfind>)[timerfind];, #nlink(<time:7_timers.timer.get>)[get];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
