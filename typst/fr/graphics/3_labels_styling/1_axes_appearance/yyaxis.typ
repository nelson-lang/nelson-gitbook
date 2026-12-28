#import "../../nelson_help.typ": *

= yyaxis <graphics:3_labels_styling.1_axes_appearance.yyaxis>

Crée ou sélectionne un axe avec deux axes y.

== Syntaxe

- #raw("yyaxis left");
- #raw("yyaxis right");
- #raw("yyaxis(ax, 'left')");
- #raw("yyaxis(ax, 'right')");

== Argument d'entrée

/ 'left': Active le cote gauche. Les nouveaux traces sont ajoutés à l'axe y de gauche.
/ 'right': Active le cote droit. Les nouveaux traces sont ajoutés à l'axe y de droite.
/ ax: Axe cible : axes.

== Description

#strong[yyaxis]; crée un graphique avec deux axes y et sélectionne le cote actif. Si l'axe courant n'a pas encore deux axes y, un second est ajouté ; s'il n'y a pas d'axe courant, il est créé.

 Les deux cotes partagent le même axe x mais chacun possède ses propres limites, couleur, échelle, direction, graduations, étiquette et enfants. Les propriétés dont le nom commence par #strong[Y]; (comme #strong[YLim];, #strong[YColor]; ou #strong[YLabel];) s'appliquent uniquement au cote actif. Interrogez #strong[YAxisLocation]; pour savoir quel cote est actif.

 Par défaut, la règle de gauche utilise la première couleur du #strong[ColorOrder]; de l'axe et la règle de droite la deuxième couleur.

 Les deux règles sont aussi disponibles comme objets via la propriété #strong[YAxis]; de l'axe : #strong[YAxis(1)]; est la règle de gauche et #strong[YAxis(2)]; la règle de droite, quel que soit le cote actif.

 #strong[cla reset]; supprime le second axe y et revient à un seul axe y.


== Exemple

``````matlab
f = figure();
x = linspace(0, 10);
yyaxis left
plot(x, sin(x))
ylabel('cote gauche')
yyaxis right
plot(x, 100 * cos(x))
ylabel('cote droit')

``````


#align(center)[#image("yyaxis.svg")]

== Voir aussi

#nlink(<graphics:2_graphics_objects.1_object_management.hold>)[hold];, #nlink(<graphics:3_labels_styling.1_axes_appearance.axis>)[axis];, #nlink(<graphics:3_labels_styling.4_labels_annotations.ylabel>)[ylabel];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
