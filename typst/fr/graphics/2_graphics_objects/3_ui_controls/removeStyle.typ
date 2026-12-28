#import "../../nelson_help.typ": *

= removeStyle <graphics:2_graphics_objects.3_ui_controls.removeStyle>

Retire des styles d'une table.

== Syntaxe

- #raw("removeStyle(t)");
- #raw("removeStyle(t, orderNumbers)");

== Argument d'entrée

/ t: une uitable.
/ orderNumbers: un entier positif ou un vecteur d'entiers positifs : des lignes de #strong[StyleConfigurations];.

== Description

#strong[removeStyle(t)]; retire tous les styles ajoutés par #strong[addStyle];.

 #strong[removeStyle(t, orderNumbers)]; retire les styles de ces lignes de #strong[t.StyleConfigurations];. Les styles restants gardent leur ordre et sont renumérotés à partir de 1.

 Un numéro d'ordre supérieur au nombre de styles provoque une erreur.


== Exemple

``````matlab
f = figure('Position', [100 100 420 180]);
t = uitable(f, 'Data', magic(4), 'Position', [10 10 400 160]);
addStyle(t, uistyle('BackgroundColor', 'y'), 'row', 2);
addStyle(t, uistyle('FontWeight', 'bold'), 'column', 1);
removeStyle(t, 1);
height(t.StyleConfigurations)
removeStyle(t);
height(t.StyleConfigurations)
``````


== Voir aussi

#nlink(<graphics:2_graphics_objects.3_ui_controls.addStyle>)[addStyle];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uistyle>)[uistyle];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uitable>)[uitable];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
