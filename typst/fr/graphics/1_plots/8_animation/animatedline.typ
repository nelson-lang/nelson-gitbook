#import "../../nelson_help.typ": *

= animatedline <graphics:1_plots.8_animation.animatedline>

Créer une ligne animée.

== Syntaxe

- #raw("an = animatedline()");
- #raw("an = animatedline(x, y)");
- #raw("an = animatedline(x, y, z)");
- #raw("an = animatedline(ax, ...)");
- #raw("an = animatedline(..., propertyName, propertyValue)");

== Argument d'entrée

/ x, y, z: coordonnées numériques: scalaires ou tableaux avec le même nombre d'éléments.
/ ax: axes cible ou objet groupe.
/ propertyName: chaîne scalaire ou vecteur de caractères.
/ propertyValue: valeur de propriété.

== Argument de sortie

/ an: objet graphique de type animatedline.

== Description

#strong[animatedline]; crée une ligne animée sans point stocké.

 #strong[animatedline(x, y)]; crée une ligne animée initialisée avec des coordonnées deux dimensions.

 #strong[animatedline(x, y, z)]; crée une ligne animée initialisée avec des coordonnées trois dimensions.

 Utilisez #strong[addpoints];, #strong[clearpoints]; et #strong[getpoints]; pour modifier ou lire les coordonnées stockées.

 #strong[MaximumNumPoints]; limite le nombre de points stockés et conserve les points les plus récents.

 Voir #nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.animatedline.properties>)[proprietes de animatedline]; pour la liste complète des propriétés.


== Exemple

``````matlab
f = figure();
ax = axes('Parent', f);
an = animatedline(ax, 'Color', [0 0.4 0.8], 'LineWidth', 2);
x = linspace(0, 2*pi, 120);
addpoints(an, x, sin(x));
drawnow
``````


#align(center)[#image("animatedline.svg")]

== Voir aussi

#nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.animatedline.properties>)[proprietes de animatedline];, #nlink(<graphics:1_plots.8_animation.addpoints>)[addpoints];, #nlink(<graphics:1_plots.8_animation.clearpoints>)[clearpoints];, #nlink(<graphics:1_plots.8_animation.getpoints>)[getpoints];, #nlink(<graphics:1_plots.8_animation.comet>)[comet];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
