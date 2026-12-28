#import "../../nelson_help.typ": *

= gcbo <graphics:2_graphics_objects.1_object_management.gcbo>

Objet graphique dont le callback est en cours d'exécution.

== Syntaxe

- #raw("h = gcbo()");
- #raw("[h, fig] = gcbo()");

== Argument de sortie

/ h: un objet graphique : l'objet dont le callback s'exécute, ou \[\] si aucun callback n'est en cours.
/ fig: un objet graphique : la figure qui contient h, ou \[\] si aucun callback n'est en cours.

== Description

#strong[h \= gcbo()]; retourne l'objet graphique propriétaire du callback en cours d'exécution, par exemple le bouton dont le #strong[Callback]; ou la #strong[CreateFcn]; s'exécute.

 Lorsque des callbacks sont imbriqués, c'est l'objet du plus interne qui est retourné.

 En dehors d'un callback, ou si l'objet a été supprimé entre-temps, #strong[h]; et #strong[fig]; sont tous deux vides (\[\]).

 #strong[\[h, fig\] \= gcbo()]; retourne aussi la figure qui contient l'objet. Si l'objet est lui-même une figure, #strong[fig]; est cette figure. Si l'objet n'appartient à aucune figure, #strong[fig]; est la figure courante (une figure est créée s'il n'en existe aucune).

 Cette fonction est utile lorsqu'une même fonction de callback est partagée par plusieurs objets et doit savoir lequel l'a déclenchée.


== Exemples

Le callback lit l'objet qui l'a appelé.

``````matlab
f = figure('Visible', 'off');
b = uicontrol(f, 'Style', 'pushbutton', 'String', 'OK', ...
  'CreateFcn', 'disp(gcbo().Style)');
isempty(gcbo())
``````

Un même callback partagé par deux boutons (cliquez sur un bouton).

``````matlab
f = figure();
cb = 'disp(gcbo().String)';
uicontrol(f, 'Style', 'pushbutton', 'String', 'Left', 'Position', [20 20 80 30], 'Callback', cb);
uicontrol(f, 'Style', 'pushbutton', 'String', 'Right', 'Position', [120 20 80 30], 'Callback', cb);
``````


== Voir aussi

#nlink(<graphics:2_graphics_objects.1_object_management.gcbf>)[gcbf];, #nlink(<graphics:2_graphics_objects.1_object_management.gco>)[gco];, #nlink(<graphics:2_graphics_objects.1_object_management.gcf>)[gcf];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uicontrol>)[uicontrol];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
