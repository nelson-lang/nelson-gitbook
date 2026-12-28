#import "../../nelson_help.typ": *

= uicontextmenu <graphics:2_graphics_objects.3_ui_controls.uicontextmenu>

Créer un objet graphique de menu contextuel.

== Syntaxe

- #raw("cm = uicontextmenu()");
- #raw("cm = uicontextmenu(parent)");
- #raw("cm = uicontextmenu(propertyName, propertyValue, ...)");
- #raw("cm = uicontextmenu(parent, propertyName, propertyValue, ...)");

== Argument d'entrée

/ parent: Objet graphique figure. Si cet argument est omis, la figure courante est utilisée.
/ propertyName: Nom de propriété : chaîne scalaire ou vecteur ligne de caractères.
/ propertyValue: Valeur compatible avec le nom de propriété.

== Argument de sortie

/ cm: Objet graphique de menu contextuel.

== Description

#strong[uicontextmenu]; crée un menu contextuel qui peut être assigné à la propriété #strong[ContextMenu]; des figures, axes, contrôles et autres objets graphiques.

 Les entrées de menu sont créées avec #strong[uimenu]; en utilisant le menu contextuel comme parent.

 Voir #nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.uicontextmenu.properties>)[proprietes de uicontextmenu]; pour la liste complète des propriétés.


== Exemple

Associer un menu contextuel a des axes.

``````matlab

f = figure();
ax = axes('Parent', f);
cm = uicontextmenu(f);
uimenu(cm, 'Text', 'Reset view', 'MenuSelectedFcn', 'disp(''reset'')');
ax.ContextMenu = cm;

``````


== Voir aussi

#nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.uicontextmenu.properties>)[proprietes de uicontextmenu];.
