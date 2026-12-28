#import "../../nelson_help.typ": *

= quiver <graphics:1_plots.5_vector_fields.quiver>

Trace de champ vectoriel 2-D.

== Syntaxe

- #raw("quiver(U, V)");
- #raw("quiver(X, Y, U, V)");
- #raw("quiver(..., scale)");
- #raw("quiver(..., LineSpec)");
- #raw("quiver(..., propertyName, propertyValue)");
- #raw("quiver(parent, ...)");
- #raw("h = quiver(...)");

== Argument d'entrée

/ X, Y: Coordonnées des bases des flèches, sous forme de scalaires, vecteurs ou matrices.
/ U, V: Composantes vectorielles, sous forme de tableaux numériques de même taille.
/ scale: Facteur d'échelle automatique. Utiliser 0 pour désactiver l'échelle automatique.
/ LineSpec: Spécification de style de ligne, marqueur et couleur.
/ parent: Parent axes ou hggroup.
/ propertyName: Nom de propriété sous forme de chaîne scalaire ou de vecteur de caractères.
/ propertyValue: Valeur de propriété.

== Argument de sortie

/ h: Objet graphique quiver.

== Description

#strong[quiver(U,V)]; trace des flèches avec les composantes vectorielles #strong[U]; et #strong[V]; sur une grille régulière.

 #strong[quiver(X,Y,U,V)]; trace les flèches aux coordonnées données par #strong[X]; et #strong[Y];.

 L'objet retourne à le type #strong[quiver];. Ses propriétés publiques incluent #strong[XData];, #strong[YData];, #strong[UData];, #strong[VData];, #strong[WData];, #strong[AutoScale];, #strong[AutoScaleFactor];, #strong[ScaleFactor];, #strong[Color];, #strong[LineStyle];, #strong[LineWidth];, #strong[Marker];, #strong[MarkerSize];, #strong[MaxHeadSize];, #strong[ShowArrowHead];, #strong[Alignment];, #strong[DisplayName]; et les propriétés graphiques communes.

 Voir #nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.quiver.properties>)[proprietes de quiver]; pour la liste complète des propriétés.


== Exemples

Tracer un champ vectoriel sur une grille régulière.

``````matlab
[X, Y] = meshgrid(-2:0.5:2, -2:0.5:2);
U = -Y;
V = X;
h = quiver(X, Y, U, V);
axis equal
``````


#align(center)[#image("quiver_1.svg")]
Styliser les flèches et désactiver l'échelle automatique.

``````matlab
x = 1:5;
y = [1 2 1 2 1];
u = [1 0 -1 0 1];
v = [0 1 0 -1 0];
h = quiver(x, y, u, v, 0, 'r--o', 'LineWidth', 1.5);
h.ShowArrowHead = 'on';
``````


#align(center)[#image("quiver_2.svg")]

== Voir aussi

#nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.quiver.properties>)[proprietes de quiver];, #nlink(<elementary_functions:1_array_creation_shape.meshgrid>)[meshgrid];, #nlink(<graphics:1_plots.5_vector_fields.quiver3>)[quiver3];, #nlink(<graphics:1_plots.1_line_plots.plot>)[plot];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [objet graphique quiver natif],
)

// Auteur: Allan CORNET
