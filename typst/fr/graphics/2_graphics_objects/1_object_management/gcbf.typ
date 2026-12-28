#import "../../nelson_help.typ": *

= gcbf <graphics:2_graphics_objects.1_object_management.gcbf>

Figure contenant l'objet dont le callback est en cours d'exécution.

== Syntaxe

- #raw("fig = gcbf()");

== Argument de sortie

/ fig: un objet graphique : une figure, ou \[\] si aucun callback n'est en cours.

== Description

#strong[fig \= gcbf()]; retourne la figure qui contient l'objet dont le callback est en cours d'exécution. C'est la même valeur que la seconde sortie de #strong[gcbo];.

 Si l'objet du callback est lui-même une figure, cette figure est retournée. S'il n'appartient à aucune figure, la figure courante est retournée (une figure est créée s'il n'en existe aucune).

 En dehors d'un callback, ou si l'objet du callback n'existe plus, #strong[gcbf]; retourne une matrice vide (\[\]).

 Contrairement à #strong[gcf];, le résultat ne dépend pas de la figure courante : un callback retrouve sa propre figure même si une autre figure est devenue courante entre-temps.


== Exemples

Le callback lit le nom de sa figure.

``````matlab
f = figure('Visible', 'off', 'Name', 'Settings');
b = uicontrol(f, 'Style', 'pushbutton', 'CreateFcn', 'disp(gcbf().Name)');
isempty(gcbf())
``````

Un bouton qui ferme sa propre figure (cliquez sur le bouton).

``````matlab
f = figure('Name', 'Dialog');
uicontrol(f, 'Style', 'pushbutton', 'String', 'Close', 'Callback', 'close(gcbf())');
``````


== Voir aussi

#nlink(<graphics:2_graphics_objects.1_object_management.gcbo>)[gcbo];, #nlink(<graphics:2_graphics_objects.1_object_management.gcf>)[gcf];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uicontrol>)[uicontrol];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
