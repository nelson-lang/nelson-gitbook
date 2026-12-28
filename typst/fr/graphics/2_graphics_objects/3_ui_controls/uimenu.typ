#import "../../nelson_help.typ": *

= uimenu <graphics:2_graphics_objects.3_ui_controls.uimenu>

Créer un objet graphique menu ou entrée de menu.

== Syntaxe

- #raw("m = uimenu()");
- #raw("m = uimenu(parent)");
- #raw("m = uimenu(propertyName, propertyValue, ...)");
- #raw("m = uimenu(parent, propertyName, propertyValue, ...)");

== Argument d'entrée

/ parent: Objet graphique figure, menu contextuel ou menu. Si cet argument est omis, la figure courante est utilisée.
/ propertyName: Nom de propriété : chaîne scalaire ou vecteur ligne de caractères.
/ propertyValue: Valeur compatible avec le nom de propriété.

== Argument de sortie

/ m: Objet graphique menu.

== Description

#strong[uimenu]; crée un menu dans la barre de menus d'une figure, un sous-menu ou une entrée de menu contextuel selon le parent.

 La propriété #strong[Text]; contrôle le libellé affiché. Les caractères esperluette sont conservés afin que la boîte a outils native expose les mnémoniques clavier.

 La propriété #strong[Position]; ordonne les menus freres. La propriété #strong[Children]; liste les enfants dans la hiérarchie graphique.

 Voir #nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.uimenu.properties>)[proprietes de uimenu]; pour la liste complète des propriétés.


== Exemple

Créer un menu de figure.

``````matlab

f = figure();
fileMenu = uimenu(f, 'Text', '&File');
uimenu(fileMenu, 'Text', 'Open', 'Accelerator', 'O');
uimenu(fileMenu, 'Text', 'Checked item', 'Checked', 'on', 'Separator', 'on');

``````


== Voir aussi

#nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.uimenu.properties>)[proprietes de uimenu];.
