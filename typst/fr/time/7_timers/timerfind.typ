#import "../nelson_help.typ": *

= timerfind <time:7_timers.timerfind>

Trouver les objets timer visibles qui correspondent à des critères de propriétés.

== Syntaxe

- #raw("out = timerfind()");
- #raw("out = timerfind('PropertyName', PropertyValue, ...)");
- #raw("out = timerfind(t, 'PropertyName', PropertyValue, ...)");
- #raw("out = timerfind(values)");

== Argument d'entrée

/ t: Tableau d'objets timer utilisé comme source de recherche.
/ PropertyName, PropertyValue: Critères de propriétés. Les timers retournés doivent correspondre à toutes les valeurs demandées.
/ values: Structure scalaire dont les champs contiennent les critères de propriétés.

== Argument de sortie

/ out: Tableau d'objets timer correspondants dont la propriété #strong[ObjectVisibility]; vaut #strong[on];.

== Description

#strong[timerfind]; retourne les objets timer visibles qui correspondent à tous les critères de propriétés spécifiés. Sans critère, elle retourne tous les timers visibles.

 Utilisez #strong[timerfindall]; pour inclure les timers dont la propriété #strong[ObjectVisibility]; vaut #strong[off];.


== Exemples

Trouver un timer visible par tag.

``````matlab
t = timer('Name', 'visibleTimer', ...
  'Tag', 'demo-visible', ...
  'TimerFcn', @(src, event) disp('visible'));
found = timerfind('Tag', 'demo-visible')
delete(t);
``````

Rechercher dans un tableau de timers fourni.

``````matlab
t1 = timer('Tag', 'groupA', 'TimerFcn', @(src, event) disp('a'));
t2 = timer('Tag', 'groupB', 'TimerFcn', @(src, event) disp('b'));
found = timerfind([t1 t2], 'Tag', 'groupB')
delete([t1 t2]);
``````


== Voir aussi

#nlink(<time:7_timers.timer>)[timer];, #nlink(<time:7_timers.timerfindall>)[timerfindall];, #nlink(<time:7_timers.timer.get>)[get];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
